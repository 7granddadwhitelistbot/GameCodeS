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
    local v19
    local parent2
    local _, _

    do
        local function prizeName(a24)
            --[[
              name: prizeName
              line: 318
            ]]
            if a24.kind ~= "tickets" then
                return string.format("%d ITEM SHARDS", a24.amount)
            end

            local stringFormat = string.format
            local amount = a24.amount
            local v27 = a24.amount ~= 1 and "TICKETS" or "TICKET"

            return stringFormat("%d CRATE %s", amount, v27)
        end
    end

    local ui = a10.UI
    local theme = a10.Theme
    local weaponInfo = a10.WeaponInfo
    local wallet = a10.Wallet
    local rules = wallet.Rules
    local segments = rules.WHEEL.segments
    local maxValue = #segments
    local v35 = 360 / maxValue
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

    local v43 = {}
    local wheelDisc2 = ui.Assets.Icons and ui.Assets.Icons.WheelDisc

    if type(wheelDisc2) ~= "string" or wheelDisc2 == "" then
        wheelDisc = nil
    else
        wheelDisc = wheelDisc2
    end

    do
        v43.disc = wheelDisc
        local wheelRim2 = ui.Assets.Icons and ui.Assets.Icons.WheelRim

        if type(wheelRim2) ~= "string" or wheelRim2 == "" then
            wheelRim = nil
        else
            wheelRim = wheelRim2
        end
    end

    do
        v43.rim = wheelRim
        local wheelHub2 = ui.Assets.Icons and ui.Assets.Icons.WheelHub

        if type(wheelHub2) ~= "string" or wheelHub2 == "" then
            wheelHub = nil
        else
            wheelHub = wheelHub2
        end
    end

    do
        v43.hub = wheelHub
        local wheelPointer2 = ui.Assets.Icons and ui.Assets.Icons.WheelPointer

        if type(wheelPointer2) ~= "string" or wheelPointer2 == "" then
            wheelPointer = nil
        else
            wheelPointer = wheelPointer2
        end
    end

    do
        v43.pointer = wheelPointer
        local wheelArc2 = ui.Assets.Icons and ui.Assets.Icons.WheelArc

        if type(wheelArc2) ~= "string" or wheelArc2 == "" then
            wheelArc = nil
        else
            wheelArc = wheelArc2
        end
    end

    do
        v43.arc = wheelArc
        local wheelWedge2 = ui.Assets.Icons and ui.Assets.Icons.WheelWedge

        if type(wheelWedge2) ~= "string" or wheelWedge2 == "" then
            wheelWedge = nil
        else
            wheelWedge = wheelWedge2
        end
    end

    v43.wedge = wheelWedge
    local v50 = maxValue == #v4

    for v51, segment in segments do
        if segment.kind ~= v4[v51] then
            v50 = false
        end
    end

    local art = v43.disc ~= nil and v50

    do
        local function segColor(a55)
            --[[
              name: segColor
              line: 78
              upvalues:
                v5 (copy, index: 1)
                colors (copy, index: 2)
            ]]
            return v5[a55.kind] or colors.Accent
        end
    end

    local v56 = ui.Window(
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
    local v57 = wallet.Counters(
        v56.Header,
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
    local parent3 = ui.Panel({Name = "WheelPanel", BackgroundTransparency = 0.25, ClipsDescendants = true, Size = udim2FromOffset(540, 540), Parent = v56.Content})
    local v59 = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 1, AnchorPoint = anchorPoint, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), ImageColor3 = colors.Gold, Parent = parent3})
    local v60 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.8, AnchorPoint = anchorPoint, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.15, 1.15), ImageColor3 = colors.Gold, Parent = parent3})
    local parent4 = ui.new("Frame", {Name = "Stage", ZIndex = 2, AnchorPoint = anchorPoint, Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(520, 520), Parent = parent3})
    local scaleObj = ui.GetScaleObj(parent4, "Fit")

    do
        local function at(a64: number, a65: number)
            --[[
              name: at
              line: 110
            ]]
            return UDim2.new(0.5, a64, 0.5, a65)
        end
    end

    if art then
        parent = ui.Image(v43.disc, {Name = "Disc", ZIndex = 2, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(520, 520), Parent = parent4})
    else
        parent = ui.new("Frame", {Name = "Disc", ZIndex = 2, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(447.2, 447.2), BackgroundColor3 = Color3.new(1, 1, 1), Parent = parent4})
        ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = parent})
        ui.Gradient(colors.PanelHi, colors.Void:Lerp(colors.Panel, 0.4), 90).Parent = parent
    end

    local v66 = if v43.wedge and maxValue == 6 then ui.Image(v43.wedge, {Name = "Flash", ImageTransparency = 1, ZIndex = 3, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(520, 520), Parent = parent4}) else nil
    local v67 = {}

    if not art then
        for _ = 1, maxValue do
            do
                local parent5 = ui.new("Frame", {Name = "Spoke", BackgroundTransparency = 0.2, BorderSizePixel = 0, ZIndex = 3, AnchorPoint = anchorPoint, Size = udim2FromOffset(6, 144.39999999999998), BackgroundColor3 = colors.Gold, Parent = parent4})
                ui.Corner(3).Parent = parent5
                table.insert(v67, parent5)
            end
        end
    end

    local function stackCount(segment)
        --[[
          name: stackCount
          line: 138
          upvalues:
            segments (copy, index: 1)
        ]]
        local v72
        local v73 = {}
        local v74 = true

        for _, segment2 in segments do
            if segment2.kind == segment.kind then
                if segment2.amount < segment.amount then
                    v73[segment2.amount] = true
                else
                    local amount = segment2.amount

                    if segment.amount < amount then
                        v74 = false
                    end
                end
            end
        end

        local v78 = 1
        v72 = v78

        for _ in v73 do
            v72 += 1
        end

        if v74 and 3 <= v72 then
            return 3
        end

        return (math.min(2, v72))
    end

    do
        local v80 = 0
        v19 = v80

        for _, segment in segments do
            if segment.kind == "tickets" then
                local amount = segment.amount
                v19 = math.max(v19, amount)
            end
        end
    end

    do
        local function isJackpot(a85)
            --[[
              name: isJackpot
              line: 162
              upvalues:
                v19 (ref, index: 1)
            ]]
            return a85.kind == "tickets" and v19 <= a85.amount and 3 <= a85.amount
        end
    end

    local v86 = {}

    for v87, seg in segments do
        do
            local ui2 = ui.new("Frame", {ZIndex = 4, Name = "Prize" .. v87, AnchorPoint = anchorPoint, Size = udim2FromOffset(120, 120), Parent = parent4})
            local ui3 = nil

            if not art then
                local v91 = v5[seg.kind] or colors.Accent
                ui3 = ui.new("Frame", {Name = "Plate", ZIndex = 4, AnchorPoint = anchorPoint, Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(108, 108), BackgroundColor3 = Color3.new(1, 1, 1), Parent = ui2})
                ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = ui3})

                local gradient = ui.Gradient
                local v93 = v6[seg.kind] or v91:Lerp(colors.Void, 0.5)
                gradient(v91, v93, 90).Parent = ui3
                ui.Stroke(colors.Gold, 3, 0.15).Parent = ui3
            end

            do
                local v94 = stackCount(seg)
                local v95 = 3 <= v94 and 54 or v94 ~= 2 and 66 or 58

                for index = 1, v94 do
                    do
                        local v97 = index - (v94 + 1) / 2
                        local icon = wallet.Icon
                        local kind = seg.kind
                        local v100 = {AnchorPoint = anchorPoint, Position = UDim2.new(0.5, (v97 * v95) * 0.36, 0.5, (math.abs(v97) * 5) + -12), ZIndex = v94 + 5 - math.floor((math.abs(v97) * 2) + 0.5), Parent = ui2}
                        icon(kind, v95, v100).Rotation = v97 * 14
                    end
                end
            end

            do
                local parent6 = ui.new("TextLabel", {Name = "Amount", AutoLocalize = false, TextSize = 34, ZIndex = 9, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, 18), Size = udim2FromOffset(110, 34), Text = tostring(seg.amount), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = ui2})
                ui.TextStroke(Color3.fromRGB(24, 8, 10), 3, 0).Parent = parent6
            end

            do
                local v102 = {frame = ui2, base = (v87 - 1) * v35, seg = seg, plate = ui3, scale = ui.CenterScale(ui2, "Win")}
                table.insert(v86, v102)
            end
        end
    end

    local parent7 = ui.new("Frame", {Name = "Dim", BackgroundTransparency = 1, ZIndex = 10, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(447.2, 447.2), BackgroundColor3 = colors.Void, Parent = parent4})
    ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = parent7})

    if v43.rim then
        ui.Image(v43.rim, {Name = "Rim", ZIndex = 11, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(520, 520), Parent = parent4})
    else
        local parent8 = ui.new("Frame", {Name = "Rim", ZIndex = 11, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(457.6, 457.6), Parent = parent4})
        ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = parent8})
        ui.Stroke(colors.Gold, 39, 0).Parent = parent8
    end

    local v105 = {}

    for index = 1, 18 do
        local v107 = math.rad(((index - 1) * 20) + 10)
        local v108 = math.sin(v107) * 228.8
        local v109 = -math.cos(v107) * 228.8

        do
            local position = UDim2.new(0.5, v108, 0.5, v109)

            if not v43.rim then
                local parent9 = ui.new("Frame", {Name = "Socket", ZIndex = 12, AnchorPoint = anchorPoint, Position = position, Size = udim2FromOffset(14, 14), BackgroundColor3 = Color3.fromRGB(170, 96, 30), Parent = parent4})
                ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = parent9})
            end

            do
                local halo = ui.Image(ui.Assets.Icons.Glow, {Name = "Halo", ImageTransparency = 1, ZIndex = 12, AnchorPoint = anchorPoint, Position = position, Size = udim2FromOffset(44, 44), ImageColor3 = imageColor3, Parent = parent4})
                local ui4 = ui.new("Frame", {Name = "Bulb", BackgroundTransparency = 1, ZIndex = 13, AnchorPoint = anchorPoint, Position = position, Size = udim2FromOffset(13, 13), BackgroundColor3 = backgroundColor3, Parent = parent4})
                ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = ui4})
                table.insert(v105, {halo = halo, core = ui4})
            end
        end
    end

    if v43.hub then
        ui.Image(v43.hub, {Name = "Hub", ZIndex = 14, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(176, 176), Parent = parent4})
    else
        local parent10 = ui.new("Frame", {Name = "Hub", ZIndex = 14, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(151.35999999999999, 151.35999999999999), BackgroundColor3 = Color3.new(1, 1, 1), Parent = parent4})
        ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = parent10})
        ui.Gradient(Color3.fromRGB(16, 19, 28), Color3.fromRGB(34, 40, 56), 90).Parent = parent10
        ui.Stroke(colors.Gold, 8, 0).Parent = parent10
    end

    local v115 = {}

    for index = 1, 3 do
        if v43.arc then
            local image = ui.Image
            local arc = v43.arc
            local v119 = {ZIndex = 15, Name = "Arc" .. index, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(130, 130), Rotation = (index - 1) * 120, Parent = parent4}
            table.insert(v115, image(arc, v119))
        else
            local newUi = ui.new
            local v121 = {ZIndex = 15, Name = "Pip" .. index, AnchorPoint = anchorPoint}

            do
                local v122 = (index - 2) * 18
                v121.Position = UDim2.new(0.5, v122, 0.5, 34)
            end

            v121.Size = udim2FromOffset(12, 12)
            v121.Parent = parent4
            local parent11 = newUi("Frame", v121)
            ui.new("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = parent11})
            table.insert(v115, parent11)
        end
    end

    local parent12 = ui.new("TextLabel", {Name = "HubSpin", Text = "SPIN", TextSize = 44, ZIndex = 16, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(123.19999999999999, 46), FontFace = fonts.Display, TextColor3 = textColor3, Parent = parent4})
    ui.TextStroke(Color3.fromRGB(40, 20, 4), 2.5, 0.1).Parent = parent12
    local v125 = ui.CenterScale(parent12, "Pulse")
    local ui5 = ui.new("TextLabel", {Name = "HubBig", AutoLocalize = false, Text = "", TextSize = 30, ZIndex = 16, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, -6), Size = udim2FromOffset(109.12, 34), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = parent4})
    ui5:GetPropertyChangedSignal("Text"):Connect(
        function()
            --[[
              line: 240
              upvalues:
                ui5 (copy, index: 1)
            ]]
            ui5.TextSize = math.clamp(math.floor(109.12 / (math.max(#ui5.Text, 1) * 0.6)), 16, 30)
        end
    )
    local ui6 = ui.new("TextLabel", {Name = "HubCap", Text = "", TextSize = 13, ZIndex = 16, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 20), Size = udim2FromOffset(109.12, 16), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = parent4})
    local ui7 = ui.new("TextButton", {Name = "HubButton", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 18, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(140.8, 140.8), Parent = parent4})
    local ui8 = ui.new("Frame", {Name = "Fx", ZIndex = 19, Position = UDim2.new(0.5, 0, 0.5, 0), Size = udim2FromOffset(0, 0), Parent = parent4})
    local v130 = Fx.Pool(ui8, 64, 19)

    if v43.pointer then
        parent2 = ui.Image(v43.pointer, {Name = "Pointer", ZIndex = 20, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0, 7), Size = udim2FromOffset(135, 135), Parent = parent4})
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

    local v133 = 0

    local function place()
        --[[
          name: place
          line: 263
          upvalues:
            parent (ref,  index: 1)
            v133 (ref,  index: 2)
            v86 (copy, index: 3)
            v67 (copy, index: 4)
            v35 (copy, index: 5)
        ]]
        parent.Rotation = v133

        for v135, v136 in v86 do
            local v137 = math.rad(v136.base + v133)
            local frame = v136.frame
            local v139 = math.sin(v137) * 145.60000000000002
            local v140 = -math.cos(v137) * 145.60000000000002
            frame.Position = UDim2.new(0.5, v139, 0.5, v140)

            if const v141 = v67[v135] then
                local v142 = math.rad((v136.base + v133) + (v35 / 2))
                local v143 = math.sin(v142) * 151.39999999999998
                local v144 = -math.cos(v142) * 151.39999999999998
                v141.Position = UDim2.new(0.5, v143, 0.5, v144)
                v141.Rotation = v136.base + v133 + (v35 / 2)
            end
        end
    end

    place()
    local rotation = 0
    local v146 = 0

    do
        local function kick(a148)
            --[[
              name: kick
              line: 281
              upvalues:
                rotation (ref, index: 1)
                v146 (ref, index: 2)
            ]]
            rotation = math.min(rotation, -a148)
            v146 = math.min(v146, -a148 * 6)
        end
    end

    do
        local function stepPointer(a150: number)
            --[[
              name: stepPointer
              line: 285
              upvalues:
                rotation (ref, index: 1)
                v146 (ref, index: 2)
                parent2 (ref, index: 3)
            ]]
            local v151 = math.min(a150, 0.05)
            local v152 = rotation * -900 - v146 * 26
            v146 += (v152 * v151)
            rotation += (v146 * v151)

            if math.abs(rotation) < 0.05 and math.abs(v146) < 0.5 then
                rotation = 0
                v146 = 0
            end

            parent2.Rotation = rotation
        end
    end

    local v153 = ui.List(Enum.FillDirection.Vertical, 12, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Top)
    local parent15 = ui.new("Frame", {Name = "Side", Size = udim2FromOffset(380, 540), v153, Parent = v56.Content})
    local parent16 = ui.new("Frame", {Name = "TitleBox", LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 46), Parent = parent15})
    local v156 = ui.DisplayText({Name = "Title", Text = "", TextSize = 38, StrokeThickness = 2, AnchorPoint = anchorPoint, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = parent16})
    local maxValue2 = 38

    local function fitTitle()
        --[[
          name: fitTitle
          line: 308
          upvalues:
            v156 (copy, index: 1)
            ui (copy, index: 2)
            parent15 (copy, index: 3)
            maxValue2 (ref,  index: 4)
        ]]
        local v159 = math.max(120, v156.AbsoluteSize.X / math.max(ui.Scale, 0.01))
        local v160 = 0 < parent15.Size.X.Offset and parent15.Size.X.Offset or v159
        v156.TextSize = math.clamp(math.floor(v160 / (math.max(#v156.Text, 1) * 0.64)), 22, maxValue2)
    end

    v156:GetPropertyChangedSignal("Text"):Connect(fitTitle)
    local ui9 = ui.new("TextLabel", {Name = "State", AutoLocalize = false, RichText = true, Text = "", TextSize = 18, LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 22), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent15})
    local parent17 = ui.new("Frame", {Name = "Odds", LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 220), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.3, (ui.Corner(14)), Parent = parent15})
    ui.new("TextLabel", {Name = "Head", Text = "ODDS", TextSize = 15, Position = udim2FromOffset(16, 10), Size = UDim2.new(1, -32, 0, 20), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent17})
    local values = table.clone(segments)

    table.sort(
        values,
        function(left, right)
            --[[
              line: 326
            ]]
            if left.chance ~= right.chance then
                local chance = left.chance
                return right.chance < chance
            end

            return left.amount < right.amount
        end
    )

    local v167 = {}

    for layoutOrder, seg in values do
        do
            local text
            local layoutOrder2 = layoutOrder

            do
                local seg2 = seg
                local v173 = ui.new
                local v174 = {Name = seg2.id, Size = udim2FromOffset(340, 30), BackgroundColor3 = v5[seg2.kind]
                    or colors.Accent, BackgroundTransparency = 1, LayoutOrder = layoutOrder2, [1] = (ui.Corner(8)), Parent = parent17}
                v173 = v173("Frame", v174)

                do
                    local stroke = ui.Stroke((v5[seg2.kind] or colors.Accent), 2, 1)
                    stroke.Parent = v173
                    local v176 = ui.new
                    local v177 = {Name = "Swatch", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 6, 0.5, 0), Size = udim2FromOffset(6, 20), BackgroundColor3 = v5[seg2.kind]
                        or colors.Accent, [1] = (ui.Corner(3)), Parent = v173}
                    v176 = v176("Frame", v177)

                    do
                        local v178 = ui.Gradient
                        local v179 = v5[seg2.kind] or colors.Accent
                        local v180 = v6[seg2.kind] or v5[seg2.kind] or colors.Accent
                        v178(v179, v180, 90).Parent = v176

                        do
                            local icon = wallet.Icon(seg2.kind, 32, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 20, 0.5, 0), Parent = v173})
                            v178 = ui.new
                            local v182 = {Name = "Name", TextSize = 17, Position = udim2FromOffset(62, 0), Size = UDim2.new(1, -126, 1, 0)}

                            if seg2.kind == "tickets" then
                                local stringFormat = string.format
                                local amount = seg2.amount
                                local v185 = seg2.amount ~= 1 and "TICKETS" or "TICKET"
                                text = stringFormat("%d CRATE %s", amount, v185)
                            else
                                text = string.format("%d ITEM SHARDS", seg2.amount)
                            end

                            v182.Text = text
                            v182.FontFace = fonts.Bold
                            v182.TextColor3 = colors.Text
                            v182.TextXAlignment = Enum.TextXAlignment.Left
                            v182.TextTruncate = Enum.TextTruncate.AtEnd
                            v182.Parent = v173
                            table.insert(v167, {frame = v173, seg = seg2, icon = icon, name = v178("TextLabel", v182), chance = ui.new("TextLabel", {Name = "Chance", AutoLocalize = false, TextSize = 18, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 0), Size = UDim2.new(0, 60, 1, 0), Text = string.format("%g%%", seg2.chance * 100), FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Right, Parent = v173}), stroke = stroke})
                        end
                    end
                end
            end
        end
    end

    local parent18 = ui.new("Frame", {Name = "Action", LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 92), Parent = parent15})
    local v187 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 1, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0, 36), Size = UDim2.new(1.25, 0, 0, 170), ImageColor3 = colors.Success, Parent = parent18})
    local v188 = ui.Button({Name = "Spin", Text = "SPIN", TextSize = 30, Style = "Success", Radius = 14, ZIndex = 2, Size = UDim2.new(1, 0, 0, 66), Parent = parent18})
    local v189 = ui.CenterScale(v188.Instance, "Pulse")
    local ui10 = ui.new("TextLabel", {Name = "Week", AutoLocalize = false, Text = "", TextSize = 14, Position = udim2FromOffset(0, 74), Size = UDim2.new(1, 0, 0, 18), FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, Parent = parent18})
    local spinning = false
    local v192 = false
    local v193 = false

    do
        local function dailies()
            --[[
              name: dailies
              line: 357
              upvalues:
                wallet (copy, index: 1)
            ]]
            local count = 0
            local v196 = wallet.Daily()

            for _, v198 in v196 do
                if v198.done then
                    count += 1
                end
            end

            if 0 < #v196 then
                return count, #v196
            end

            return count, 3
        end
    end

    local function paint()
        --[[
          name: paint
          line: 366
          upvalues:
            spinning (ref,  index: 1)
            v192 (ref,  index: 2)
            wallet (copy, index: 3)
            rules (copy, index: 4)
            v193 (ref,  index: 5)
            a10 (copy, index: 6)
            v156 (copy, index: 7)
            ui9 (copy, index: 8)
            colors (copy, index: 9)
            ui10 (copy, index: 10)
            v188 (copy, index: 11)
            parent12 (copy, index: 12)
            ui5 (copy, index: 13)
            ui6 (copy, index: 14)
            v115 (copy, index: 15)
            v43 (copy, index: 16)
            ui (copy, index: 17)
            parent7 (copy, index: 18)
            theme (copy, index: 19)
            v60 (copy, index: 20)
            v59 (copy, index: 21)
            v57 (copy, index: 22)
        ]]
        if spinning or v192 then
            return
        end

        local backgroundTransparency
        local imageTransparency
        local imageTransparency2
        local v203 = wallet.Spins()
        local v204 = wallet.SpinsEarned()
        local perWeek = rules.WHEEL.perWeek
        local count = 0
        local v207 = wallet.Daily()

        for _, v209 in v207 do
            if v209.done then
                count += 1
            end
        end

        local v210 = not (0 < #v207) and 3 or #v207
        local visible = 0 < v203
        v193 = visible
        local v212 = visible and "ready" or perWeek <= v204 and "week" or v210 <= count and "tomorrow" or "earn"
        local t = a10.Loc.T

        if v212 == "ready" then
            v156.Text = not (1 < v203) and "SPIN READY!" or string.format("%d SPINS READY", v203)
            ui9.Text = if 1 < v203 then t("Unused spins expire on Monday") else t("Spin the wheel for today's prize")
        elseif v212 == "week" then
            v156.Text = string.format("ALL %d SPINS USED", perWeek)
            ui9.Text = string.format("%s %s", t("New spins in"), wallet.Left(wallet.WeekLeft()))
        elseif v212 == "tomorrow" then
            v156.Text = "COME BACK TOMORROW"
            ui9.Text = string.format("%s %s", t("New dailies in"), wallet.Left(wallet.DayLeft()))
        else
            v156.Text = "EARN TODAY'S SPIN"
            ui9.Text = string.format("%s  ·  <font color=\"#%s\">%d / %d</font>", t("Finish all 3 dailies"), colors.Success:ToHex(), count, v210)
        end

        ui10.Text = string.format("%s %d / %d", t("Spins this week"), v204, perWeek)
        v188:SetEnabled(true)
        local style = visible and "Success" or "Primary"
        v188:SetStyle(style)
        local text = visible and "SPIN" or "DAILY QUESTS  ›"
        v188:SetText(text)
        parent12.Visible = visible
        parent12.TextTransparency = 0
        ui5.Visible = not visible
        ui6.Visible = not visible

        for v216, v217 in v115 do
            local v218
            v217.Visible = v212 == "earn"

            if v216 <= count then
                v218 = colors.Success
            else
                v218 = Color3.fromRGB(70, 76, 94)
            end

            if v217:IsA("ImageLabel") then
                v217.ImageColor3 = v218
            else
                v217.BackgroundColor3 = v218
            end
        end

        if v212 == "earn" then
            ui5.Text = string.format("%d / %d", count, v210)
            ui6.Text = "DAILIES"
        elseif v212 == "tomorrow" then
            ui5.Text = wallet.Left(wallet.DayLeft())
            ui6.Text = "NEXT SPIN"
        elseif v212 == "week" then
            ui5.Text = wallet.Left(wallet.WeekLeft())
            ui6.Text = "NEW SPINS"
        end

        ui5.Position = if v212 == "earn" and not v43.arc then UDim2.new(0.5, 0, 0.5, -10) else UDim2.new(0.5, 0, 0.5, -6)
        local tween = ui.Tween
        local smooth = theme.Tween.Smooth
        local v221 = {}

        if visible then
            backgroundTransparency = 1
        else
            backgroundTransparency = 0.45
        end

        v221.BackgroundTransparency = backgroundTransparency
        tween(parent7, smooth, v221)
        local tween2 = ui.Tween
        local smooth2 = theme.Tween.Smooth
        local v224 = {}

        if visible then
            imageTransparency = 0.62
        else
            imageTransparency = 0.88
        end

        v224.ImageTransparency = imageTransparency
        tween2(v60, smooth2, v224)
        local tween3 = ui.Tween
        local smooth3 = theme.Tween.Smooth
        local v227 = {}

        if visible then
            imageTransparency2 = 0.9
        else
            imageTransparency2 = 1
        end

        v227.ImageTransparency = imageTransparency2
        tween3(v59, smooth3, v227)
        v57.Set("tickets", wallet.Shown("tickets"))
    end

    local function lamps(timestamp, a230)
        --[[
          name: lamps
          line: 427
          upvalues:
            v105 (copy, index: 1)
        ]]
        for v231, v232 in v105 do
            local v233

            if a230 == "spin" then
                if (v231 + math.floor(timestamp * 22)) % 3 == 0 then
                    v233 = 1
                else
                    v233 = 0.15
                end
            else
                v233 = if a230 == "ready" then math.clamp((math.sin((timestamp * 4) - (v231 * 0.7)) * 0.5) + 0.5, 0, 1) else a230 ~= "win"
                    and 0
                    or math.floor(timestamp * 8) % 2 ~= 0 and 0.2
                    or 1
            end

            v232.core.BackgroundTransparency = 1 - (v233 * 0.92)
            v232.halo.ImageTransparency = 1 - (v233 * 0.55)
        end
    end

    local v234 = 0

    do
        local timestamp = os.clock()

        ui.Every(
            parent4,
            0.03333333333333333,
            function()
                --[[
                  line: 445
                  upvalues:
                    v56 (copy, index: 1)
                    timestamp (ref,  index: 2)
                    v59 (copy, index: 3)
                    spinning (ref,  index: 4)
                    rotation (ref,  index: 5)
                    v146 (ref,  index: 6)
                    parent2 (ref,  index: 7)
                    lamps (copy, index: 8)
                    v234 (ref,  index: 9)
                    v193 (ref,  index: 10)
                    v192 (ref,  index: 11)
                    v189 (copy, index: 12)
                    v187 (copy, index: 13)
                    v125 (copy, index: 14)
                ]]
                if not v56.Root.Visible then
                    return
                end

                local timestamp2 = os.clock()
                local elapsedTime = timestamp2 - timestamp
                timestamp = timestamp2
                v59.Rotation = (timestamp2 * 6) % 360

                if spinning then
                    return
                end

                local v238 = math.min(elapsedTime, 0.05)
                local v239 = rotation * -900 - v146 * 26
                v146 += (v239 * v238)
                rotation += (v146 * v238)

                if math.abs(rotation) < 0.05 and math.abs(v146) < 0.5 then
                    rotation = 0
                    v146 = 0
                end

                parent2.Rotation = rotation
                lamps(timestamp2, timestamp2 < v234 and "win" or v193 and "ready" or "off")
                local v240 = math.sin(timestamp2 * 4) * 0.5 + 0.5
                local v241 = v193 and not v192
                v189.Scale = not v241 and 1 or v240 * 0.035 + 1
                v187.ImageTransparency = not v241 and 1 or (1 - v240) * 0.3 + 0.55
                v125.Scale = not v241 and 1 or v240 * 0.06 + 1
            end
        )
    end

    ui.Every(
        v56.Root,
        1,
        function()
            --[[
              line: 466
              upvalues:
                v56 (copy, index: 1)
                spinning (ref,  index: 2)
                v193 (ref,  index: 3)
                paint (copy, index: 4)
            ]]
            if v56.Root.Visible and not spinning and not v193 then
                paint()
            end
        end
    )

    local v242 = nil

    local function closeReveal()
        --[[
          name: closeReveal
          line: 474
          upvalues:
            v242 (ref,  index: 1)
            v192 (ref,  index: 2)
            a10 (copy, index: 3)
            ui (copy, index: 4)
            wallet (copy, index: 5)
            v57 (copy, index: 6)
            paint (copy, index: 7)
            v193 (ref,  index: 8)
            v188 (copy, index: 9)
        ]]
        if v242 and v192 then
            v192 = false
            task.delay(0.2, a10.MenuManager.Reselect)
            local v244 = {BackgroundTransparency = 1}
            ui.Tween(v242.root, TweenInfo.new(0.18), v244)
            ui.FadeOut(v242.card, TweenInfo.new(0.15))

            task.delay(
                0.18,
                function()
                    --[[
                      line: 482
                      upvalues:
                        v192 (ref, index: 1)
                        v242 (ref, index: 2)
                    ]]
                    if not v192 and v242 then
                        v242.root.Visible = false
                    end
                end
            )

            wallet.Hold("tickets", nil)
            v57.Set("tickets", wallet.Tickets())
            paint()

            if v193 then
                v188:SetText("SPIN AGAIN")
            end
        end
    end

    local function buildReveal()
        --[[
          name: buildReveal
          line: 495
          upvalues:
            v242 (ref,  index: 1)
            ui (copy, index: 2)
            colors (copy, index: 3)
            v56 (copy, index: 4)
            anchorPoint (copy, index: 5)
            udim2FromOffset (copy, index: 6)
            fonts (copy, index: 7)
            Fx (copy, index: 8)
            closeReveal (copy, index: 9)
        ]]
        if v242 then
            return
        end

        v242 = {}
        v242.root = ui.new("TextButton", {Name = "Reveal", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = false, Visible = false, ZIndex = 50, (ui.Corner(16)), Parent = v56.Holder})
        v242.card = ui.new("Frame", {Name = "Card", ZIndex = 51, AnchorPoint = anchorPoint, Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(560, 470), Parent = v242.root})
        v242.rays = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 1, ZIndex = 51, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0, 150), Size = udim2FromOffset(480, 480), Parent = v242.card})
        v242.rays2 = ui.Image(ui.Assets.Fx.RaysThin, {Name = "RaysThin", ImageTransparency = 1, ZIndex = 51, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0, 150), Size = udim2FromOffset(400, 400), Parent = v242.card})
        v242.glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 1, ZIndex = 52, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0, 150), Size = udim2FromOffset(340, 340), Parent = v242.card})
        v242.icons = ui.new("Frame", {Name = "Prize", ZIndex = 53, AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0, 150), Size = udim2FromOffset(260, 200), Parent = v242.card})
        v242.iconScale = ui.CenterScale(v242.icons, "Slam")
        v242.banner = ui.new("Frame", {Name = "Banner", AnchorPoint = anchorPoint, Position = UDim2.new(0.5, 0, 0, 17), Size = udim2FromOffset(200, 34), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 54, (ui.Corner(17)), Parent = v242.card})
        v242.bannerGrad = ui.Gradient(colors.Gold, colors.Gold, 90)
        v242.bannerGrad.Parent = v242.banner
        v242.bannerText = ui.new("TextLabel", {Name = "Text", Text = "YOU WON", TextSize = 20, ZIndex = 55, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = colors.Text, Parent = v242.banner})
        ui.TextStroke(colors.Void, 1.5, 0.5).Parent = v242.bannerText
        v242.amount = ui.DisplayText({Name = "Amount", AutoLocalize = false, Text = "", TextSize = 56, StrokeThickness = 2, ZIndex = 54, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 262), Size = UDim2.new(1, 0, 0, 60), TextColor3 = colors.Text, Parent = v242.card})
        v242.sub = ui.new("TextLabel", {Name = "Sub", AutoLocalize = false, Text = "", TextSize = 18, ZIndex = 54, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 324), Size = UDim2.new(1, 0, 0, 22), FontFace = fonts.Bold, TextColor3 = colors.TextDim, Parent = v242.card})
        v242.collect = ui.Button({Name = "Collect", Text = "COLLECT", TextSize = 24, Style = "Success", Radius = 14, ZIndex = 54, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 372), Size = udim2FromOffset(280, 64), Parent = v242.card})
        v242.fxLayer = ui.new("Frame", {Name = "Fx", ZIndex = 56, Position = UDim2.new(0.5, 0, 0, 150), Size = udim2FromOffset(0, 0), Parent = v242.card})
        v242.fx = Fx.Pool(v242.fxLayer, 40, 56)
        v242.root.Activated:Connect(closeReveal)
        v242.collect.Activated:Connect(closeReveal)
    end

    do
        local function prizeText(a247)
            --[[
              name: prizeText
              line: 521
            ]]
            if a247.kind ~= "tickets" then
                return (string.format("+%d ITEM SHARDS", a247.amount))
            end

            local stringFormat = string.format
            local amount = a247.amount
            local v250 = a247.amount ~= 1 and "CRATE TICKETS" or "CRATE TICKET"

            return (stringFormat("+%d %s", amount, v250))
        end
    end

    local function prizeSub(segment, a253)
        --[[
          name: prizeSub
          line: 525
          upvalues:
            a10 (copy, index: 1)
            weaponInfo (copy, index: 2)
            rules (copy, index: 3)
        ]]
        local result = type(a253) == "table" and a253.result or nil
        local t, v256
        local formattedText
        local v258
        local v259, v260, v261, v262 = false, false, false, false

        if segment.kind == "shards" and type(result) == "table" then
            local stack = result.stack

            if type(stack) ~= "table" then
                v260 = true
            elseif type(stack.item) ~= "string" then
                v260 = true
            else
                local t2 = a10.Loc.T
                v256 = t2(string.upper(weaponInfo.Name(stack.item)))

                if stack.unlocked then
                    v258 = "  ·  " .. t2("UNLOCKED!")
                elseif stack.ready then
                    v258 = "  ·  " .. t2("READY TO UPGRADE")
                else
                    v258 = ""
                end

                v259 = true
            end
        end

        if v259 then
            return v256 .. v258
        end

        if v260 then
            if type(result.ticket) ~= "table" then
                v262 = true
            elseif not (0 < (tonumber(result.ticket.count) or 0)) then
                v262 = true
            else
                local flooredValue = math.floor((tonumber(result.ticket.count) or 0))
                t = a10.Loc.T

                if flooredValue ~= 1 then
                    formattedText = string.format("Everything maxed: +%d tickets instead", flooredValue)
                else
                    formattedText = "Everything maxed: +1 ticket instead"
                end

                v261 = true
            end
        end

        if v261 then
            return t(formattedText)
        end

        if v262 then
            return a10.Loc.T("Shards for a random item")
        end

        return a10.Loc.T(string.format("%d tickets open a crate", rules.CRATE_TICKETS))
    end

    local function showReveal(segment, a268)
        --[[
          name: showReveal
          line: 542
          upvalues:
            buildReveal (copy, index: 1)
            v192 (ref,  index: 2)
            v5 (copy, index: 3)
            colors (copy, index: 4)
            v19 (ref,  index: 5)
            ui (copy, index: 6)
            v242 (ref,  index: 7)
            v56 (copy, index: 8)
            stackCount (copy, index: 9)
            wallet (copy, index: 10)
            anchorPoint (copy, index: 11)
            theme (copy, index: 12)
            a10 (copy, index: 13)
            prizeSub (copy, index: 14)
        ]]
        local v269
        local ui2
        local imageTransparency
        local v272
        buildReveal()
        v192 = true
        local v273 = v5[segment.kind] or colors.Accent
        local v274 = segment.kind == "tickets" and v19 <= segment.amount and 3 <= segment.amount
        ui.GetScaleObj(v242.card, "Fit").Scale = math.min(1, (v56.Holder.Size.Y.Offset - 40) / 470)
        v242.root.Visible = true
        v242.root.BackgroundTransparency = 1
        local v275 = {BackgroundTransparency = 0.3}
        ui.Tween(v242.root, TweenInfo.new(0.25), v275)
        ui.Unfade(v242.card)

        for _, child in v242.icons:GetChildren() do
            child:Destroy()
        end

        local v278 = stackCount(segment)

        if not (3 <= v278) then
            v269 = v278 ~= 2 and 150 or 130
        else
            v269 = 120
        end

        for index = 1, v278 do
            local v280 = index - (v278 + 1) / 2
            local icon = wallet.Icon
            local kind = segment.kind
            local v283 = {AnchorPoint = anchorPoint, Position = UDim2.new(0.5, (v280 * v269) * 0.4, 0.5, math.abs(v280) * 10), ZIndex = v278 + 53 - math.floor((math.abs(v280) * 2) + 0.5), Parent = v242.icons}
            icon(kind, v269, v283).Rotation = v280 * 14
        end

        v242.iconScale.Scale = 0.5
        ui.Tween(v242.iconScale, theme.Tween.Slam, {Scale = 1})
        local rays = v242.rays
        local rays2 = v242.rays2
        local glow = v242.glow
        rays.ImageColor3 = v273
        rays2.ImageColor3 = v273
        glow.ImageColor3 = v273
        local rays3 = v242.rays
        local rays22 = v242.rays2
        local glow2 = v242.glow
        rays3.ImageTransparency = 1
        rays22.ImageTransparency = 1
        glow2.ImageTransparency = 1
        local tween = ui.Tween
        local rays4 = v242.rays
        local tweenInfo = TweenInfo.new(0.5)
        local v293 = {}

        if v274 then
            ui2 = 0.45
            ui2 = ui
        else
            ui2 = 0.62
            ui2 = ui
        end

        v293.ImageTransparency = ui2
        tween(rays4, tweenInfo, v293)
        local tween2 = ui2.Tween
        local rays23 = v242.rays2
        local v296 = TweenInfo.new(0.5)
        local v297 = {}

        if v274 then
            imageTransparency = 0.55
        else
            imageTransparency = 0.72
        end

        v297.ImageTransparency = imageTransparency
        tween2(rays23, v296, v297)
        local v298 = {ImageTransparency = 0.35}
        ui.Tween(v242.glow, TweenInfo.new(0.35), v298)
        v242.bannerGrad.Color = ColorSequence.new(theme.Lighten(v273, 0.12), v273:Lerp(colors.Void, 0.2))
        v242.bannerText.Text = v274 and "JACKPOT!" or "YOU WON"
        ui.Pop(v242.banner, 1.5, theme.Tween.Slam)
        local amount = v242.amount
        local t = a10.Loc.T

        if segment.kind ~= "tickets" then
            v272 = string.format("+%d ITEM SHARDS", segment.amount)
        else
            v296 = string.format
            local amount2 = segment.amount
            local v302 = segment.amount ~= 1 and "CRATE TICKETS" or "CRATE TICKET"
            v272 = v296("+%d %s", amount2, v302)
        end

        amount.Text = t(v272)
        local amount3 = v242.amount
        amount3.TextColor3 = wallet.COLORS[segment.kind] or colors.Text
        v242.sub.Text = prizeSub(segment, a268)
        ui.Enter(v242.amount, Vector2.new(0, 18), 0.08)
        ui.Enter(v242.sub, Vector2.new(0, 12), 0.14)
        ui.Enter(v242.collect.Instance, Vector2.new(0, 22), 0.22)
        local fx = v242.fx
        local v305 = v274 and 34 or 22
        fx:Burst(v305, {mode = "point", speed = 520, sparkLen = 110, size = 20, life = 0.9, colors = {v273, theme.Lighten(v273, 0.3), colors.Gold}, white = theme.Lighten(v273, 0.55)})
        local fx2 = v242.fx
        local v307 = v274 and 14 or 8
        fx2:Burst(v307, {mode = "box", kind = "sparkle", speed = 140, size = 26, life = 1.4, grav = -40, box = Vector2.new(260, 160), colors = {colors.Gold, theme.Lighten(v273, 0.3)}})

        if ui.Gamepad then
            task.delay(
                0.3,
                function()
                    --[[
                      line: 582
                      upvalues:
                        v192 (ref, index: 1)
                        v242 (ref, index: 2)
                    ]]
                    if v192 and v242 then
                        game:GetService("GuiService").SelectedObject = v242.collect.Instance
                    end
                end
            )
        end
    end

    ui.Every(
        v56.Root,
        0.03333333333333333,
        function()
            --[[
              line: 590
              upvalues:
                v242 (ref, index: 1)
                v192 (ref, index: 2)
            ]]
            if v242 and v192 then
                local timestamp = os.clock()
                v242.rays.Rotation = (timestamp * 14) % 360
                v242.rays2.Rotation = -(timestamp * 9) % 360
            end
        end
    )

    do
        local count = 0

        landing = function(a310, a311)
            --[[
              name: landing
              line: 600
              upvalues:
                v192 (ref,  index: 1)
                count (ref,  index: 2)
                v86 (copy, index: 3)
                segments (copy, index: 4)
                v5 (copy, index: 5)
                colors (copy, index: 6)
                v19 (ref,  index: 7)
                a10 (copy, index: 8)
                v66 (copy, index: 9)
                v133 (ref,  index: 10)
                ui (copy, index: 11)
                theme (copy, index: 12)
                v130 (copy, index: 13)
                v59 (copy, index: 14)
                v60 (copy, index: 15)
                v234 (ref,  index: 16)
                v167 (copy, index: 17)
                v156 (copy, index: 18)
                ui9 (copy, index: 19)
                prizeSub (copy, index: 20)
                v56 (copy, index: 21)
                showReveal (copy, index: 22)
            ]]
            local v312
            local stringFormat
            local text
            v192 = true
            local v315 = count
            local v316 = v86[a310]
            local segment = segments[a310]
            local v318 = v5[segment.kind] or colors.Accent
            local v319 = segment.kind == "tickets" and v19 <= segment.amount and 3 <= segment.amount
            local play = a10.Sounds.Play
            local v321 = v319 and "Drop_Open_Golden" or "Card_Reveal"
            play(v321)
            local play2 = a10.Sounds.Play
            local v323 = v319 and "NewItem_Fanfare" or "Coin"
            play2(v323)

            if v66 then
                v66.Rotation = v316.base + v133
                v66.ImageTransparency = 0.25
                local v324 = {ImageTransparency = 0.75}
                ui.Tween(v66, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v324)
            elseif v316.plate then
                ui.Bump(v316.plate, 0.25)
            end

            v316.scale.Scale = 1.45
            ui.Tween(v316.scale, theme.Tween.Slam, {Scale = 1.15})
            local v325 = math.rad(v316.base + v133)

            if v319 then
                v312 = 36
            else
                v312 = 24
            end

            v130:Burst(v312, {mode = "point", jitter = 20, speed = 460, sparkLen = 90, size = 16, life = 0.8, at = Vector2.new(math.sin(v325) * 145.60000000000002, -math.cos(v325) * 145.60000000000002), colors = {v318, theme.Lighten(v318, 0.3), colors.Gold}, white = theme.Lighten(v318, 0.55)})
            v59.ImageColor3 = v318
            v59.ImageTransparency = 0.6
            local v326 = {ImageTransparency = 0.9}
            ui.Tween(v59, TweenInfo.new(1.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v326)
            v60.ImageColor3 = v318
            v60.ImageTransparency = 0.35
            local v327 = {ImageTransparency = 0.7}
            ui.Tween(v60, TweenInfo.new(1.2), v327)
            v234 = os.clock() + 1.4

            for _, v329 in v167 do
                local v330 = v329.seg == segment
                v329.stroke.Transparency = v330 and 0.1 or 1
                v329.frame.BackgroundTransparency = v330 and 0.78 or 1
            end

            if segment.kind ~= "tickets" then
                text = string.format("+%d ITEM SHARDS", segment.amount)
            else
                stringFormat = string.format
                local amount = segment.amount
                local v332 = segment.amount ~= 1 and "CRATE TICKETS" or "CRATE TICKET"
                text = stringFormat("+%d %s", amount, v332)
            end

            v156.Text = text
            ui9.Text = prizeSub(segment, a311)
            ui.Pop(v156, 0.7)

            task.delay(
                0.75,
                function()
                    --[[
                      line: 638
                      upvalues:
                        v315 (copy, index: 1)
                        count (ref,  index: 2)
                        v192 (ref,  index: 3)
                        v56 (copy, index: 4)
                        v316 (copy, index: 5)
                        showReveal (copy, index: 6)
                        segment (copy, index: 7)
                        a311 (copy, index: 8)
                        v167 (copy, index: 9)
                        ui (copy, index: 10)
                        v59 (copy, index: 11)
                        colors (copy, index: 12)
                        v60 (copy, index: 13)
                    ]]
                    if v315 ~= count or not v192 or not v56.Root.Visible then
                        return
                    end

                    v316.scale.Scale = 1
                    showReveal(segment, a311)

                    task.delay(
                        1.2,
                        function()
                            --[[
                              line: 644
                              upvalues:
                                v167 (copy, index: 1)
                                ui (copy, index: 2)
                                v59 (copy, index: 3)
                                colors (copy, index: 4)
                                v60 (copy, index: 5)
                            ]]
                            for _, v334 in v167 do
                                local v335 = {Transparency = 1}
                                ui.Tween(v334.stroke, TweenInfo.new(0.6), v335)
                                local v336 = {BackgroundTransparency = 1}
                                ui.Tween(v334.frame, TweenInfo.new(0.6), v336)
                            end

                            v59.ImageColor3 = colors.Gold
                            v60.ImageColor3 = colors.Gold
                        end
                    )
                end
            )
        end

        local function spinTo(a338, a339, a340: number, a341)
            --[[
              name: spinTo
              line: 655
              upvalues:
                v35 (copy, index: 1)
                v133 (ref,  index: 2)
                runService (copy, index: 3)
                count (ref,  index: 4)
                place (copy, index: 5)
                lamps (copy, index: 6)
                a10 (copy, index: 7)
                rotation (ref,  index: 8)
                v146 (ref,  index: 9)
                parent2 (ref,  index: 10)
                spinning (ref,  index: 11)
                landing (copy, index: 12)
            ]]
            local v342 = -((a338 - 1) * v35) + ((math.random() - 0.5) * v35) * 0.6
            local v343 = v133
            local v344 = (v342 - v343) % 360 + 1080
            local clampedValue = math.clamp((3 * v344) / math.max(a341, 1), 3.2, 4.8)
            local timestamp = os.clock()
            local timestamp2 = timestamp
            local flooredValue = math.floor((v343 + (v35 / 2)) / v35)
            local renderSteppedConnection = nil

            renderSteppedConnection = runService.RenderStepped:Connect(
                function()
                    --[[
                      line: 666
                      upvalues:
                        a340 (copy, index: 1)
                        count (ref,  index: 2)
                        renderSteppedConnection (ref,  index: 3)
                        timestamp (copy, index: 4)
                        clampedValue (copy, index: 5)
                        v344 (copy, index: 6)
                        v133 (ref,  index: 7)
                        v343 (copy, index: 8)
                        place (copy, index: 9)
                        lamps (copy, index: 10)
                        v35 (copy, index: 11)
                        flooredValue (ref,  index: 12)
                        a10 (copy, index: 13)
                        rotation (ref,  index: 14)
                        v146 (ref,  index: 15)
                        timestamp2 (ref,  index: 16)
                        parent2 (ref,  index: 17)
                        spinning (ref,  index: 18)
                        landing (copy, index: 19)
                        a338 (copy, index: 20)
                        a339 (copy, index: 21)
                    ]]
                    local v350

                    if a340 ~= count then
                        renderSteppedConnection:Disconnect()
                        return
                    end

                    local timestamp3 = os.clock()
                    local clampedValue2 = math.clamp((timestamp3 - timestamp) / clampedValue, 0, 1)
                    local v353 = (3 * v344) / clampedValue * (function(...) return (...) ^ 2 end)(((1 - clampedValue2)))
                    v133 = v343 + (v344 * (1 - ((function(...) return (...) ^ 3 end)(((1 - clampedValue2))))))
                    place()

                    if not (clampedValue2 < 0.85) then
                        v350 = "ready"
                    else
                        v350 = "spin"
                    end

                    lamps(timestamp3, v350)
                    local flooredValue2 = math.floor((v133 + (v35 / 2)) / v35)

                    if flooredValue2 ~= flooredValue then
                        flooredValue = flooredValue2
                        a10.Sounds.Play("Tick", {volume = 0.9, minGap = 0.035, pitch = (math.clamp(v353 / 900, 0, 1) * 0.3) + 0.92})
                        local clampedValue3 = math.clamp(10 + (v353 * 0.018), 12, 30)
                        rotation = math.min(rotation, -clampedValue3)
                        v146 = math.min(v146, -clampedValue3 * 6)
                    end

                    local v356 = math.min(timestamp3 - timestamp2, 0.05)
                    local v357 = rotation * -900 - v146 * 26
                    v146 += (v357 * v356)
                    rotation += (v146 * v356)

                    if math.abs(rotation) < 0.05 and math.abs(v146) < 0.5 then
                        rotation = 0
                        v146 = 0
                    end

                    parent2.Rotation = rotation
                    timestamp2 = timestamp3

                    if 1 <= clampedValue2 then
                        renderSteppedConnection:Disconnect()
                        v133 %= 360
                        place()
                        spinning = false
                        landing(a338, a339)
                    end
                end
            )
        end

        do
            local function spin()
                --[[
                  name: spin
                  line: 695
                  upvalues:
                    spinning (ref,  index: 1)
                    v192 (ref,  index: 2)
                    wallet (copy, index: 3)
                    a10 (copy, index: 4)
                    ui (copy, index: 5)
                    parent3 (copy, index: 6)
                    count (ref,  index: 7)
                    v188 (copy, index: 8)
                    v189 (copy, index: 9)
                    v187 (copy, index: 10)
                    parent12 (copy, index: 11)
                    v125 (copy, index: 12)
                    v156 (copy, index: 13)
                    ui9 (copy, index: 14)
                    v133 (ref,  index: 15)
                    place (copy, index: 16)
                    v105 (copy, index: 17)
                    rotation (ref,  index: 18)
                    v146 (ref,  index: 19)
                    parent2 (ref,  index: 20)
                    runService (copy, index: 21)
                    segments (copy, index: 22)
                    paint (copy, index: 23)
                    spinTo (copy, index: 24)
                ]]
                if spinning or v192 then
                    return
                end

                local timestamp
                local v360

                if wallet.Spins() <= 0 then
                    a10.Sounds.Play("Error")
                    ui.Shake(parent3, 6)
                    a10.Toast("Finish all three daily quests to earn a spin", "warning")

                    return
                end

                spinning = true
                count += 1
                local v361 = count
                v188:SetEnabled(false)
                v188:SetText("SPINNING...")
                v189.Scale = 1
                v187.ImageTransparency = 1
                parent12.TextTransparency = 0.55
                v125.Scale = 1
                v156.Text = "GOOD LUCK!"
                ui9.Text = ""
                a10.Sounds.Play("Whoosh")
                local v362 = nil
                local v363 = nil
                task.spawn(
                    function()
                        --[[
                          line: 719
                          upvalues:
                            wallet (copy, index: 1)
                            v362 (ref,  index: 2)
                            v363 (ref,  index: 3)
                        ]]
                        v362, v363 = wallet.Spin()
                    end
                )
                local v364 = v133
                local timestamp2 = os.clock()
                local v366 = 0
                timestamp = timestamp2

                while v361 == count do
                    local timestamp3 = os.clock()
                    local elapsedTime = timestamp3 - timestamp
                    local elapsedTime2 = timestamp3 - timestamp2

                    if not (elapsedTime2 < 0.2) then
                        if v362 == false then
                            break
                        end

                        if v362 == true and 900 <= v366 then
                            break
                        end

                        v366 = math.min(1100, v366 + (2800 * elapsedTime))
                        v133 += (v366 * elapsedTime)
                    else
                        v133 = v364 - (math.sin(((elapsedTime2 / 0.2) * math.pi) / 2) * 9)
                    end

                    place()

                    for v370, v371 in v105 do
                        local v372

                        if (v370 + math.floor(timestamp3 * 22)) % 3 == 0 then
                            v372 = 1
                        else
                            v372 = 0.15
                        end

                        v371.core.BackgroundTransparency = 1 - (v372 * 0.92)
                        v371.halo.ImageTransparency = 1 - (v372 * 0.55)
                    end

                    local v373 = math.min(elapsedTime, 0.05)
                    local v374 = rotation * -900 - v146 * 26
                    v146 += (v374 * v373)
                    rotation += (v146 * v373)

                    if not (math.abs(rotation) < 0.05) or not (math.abs(v146) < 0.5) then
                        parent2.Rotation = rotation
                        runService.RenderStepped:Wait()
                        timestamp = timestamp3
                    else
                        rotation = 0
                        v146 = 0
                        parent2.Rotation = rotation
                        runService.RenderStepped:Wait()
                        timestamp = timestamp3
                    end
                end

                if v361 ~= count then
                    return
                end

                if v362 and type(v363) == "table" and type(v363.index) == "number" and segments[v363.index] then
                    spinTo(v363.index, v363, v361, v366)
                    return
                end

                spinning = false
                a10.Sounds.Play("Error")
                local toast = a10.Toast

                if type(v363) ~= "string" then
                    v360 = "Try again"
                else
                    v360 = v363
                end

                toast(v360, "error")
                paint()
            end

            v188.Activated:Connect(
                function()
                    --[[
                      line: 760
                      upvalues:
                        spinning (ref,  index: 1)
                        v192 (ref,  index: 2)
                        wallet (copy, index: 3)
                        a10 (copy, index: 4)
                        spin (copy, index: 5)
                    ]]
                    if spinning or v192 then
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
                      line: 770
                      upvalues:
                        v193 (ref,  index: 1)
                        spin (copy, index: 2)
                    ]]
                    if v193 then
                        task.spawn(spin)
                    end
                end
            )
        end

        wallet.Changed:Connect(
            function()
                --[[
                  line: 775
                  upvalues:
                    v56 (copy, index: 1)
                    paint (copy, index: 2)
                ]]
                if v56.Root.Visible then
                    paint()
                end
            end
        )

        do
            local function placeRows(a377: number?, a378: number, a379, a380: number, textSize: number)
                --[[
                  name: placeRows
                  line: 782
                  upvalues:
                    v167 (copy, index: 1)
                    udim2FromOffset (copy, index: 2)
                    parent17 (copy, index: 3)
                ]]
                local flooredValue = math.floor((a379 - 24 - ((a377 - 1) * 10)) / a377)

                for v383, v384 in v167 do
                    local v385 = (v383 - 1) % a377
                    local flooredValue2 = math.floor((v383 - 1) / a377)
                    v384.frame.Position = udim2FromOffset((v385 * (flooredValue + 10)) + 12, (flooredValue2 * (a378 + 2)) + 36)
                    v384.frame.Size = udim2FromOffset(flooredValue, a378)
                    v384.icon.Size = udim2FromOffset(a380, a380)
                    v384.name.Position = udim2FromOffset((a380 + 20) + 10, 0)
                    v384.name.Size = UDim2.new(1, -(((a380 + 20) + 10) + 66), 1, 0)
                    v384.name.TextSize = textSize
                end

                local ceilingValue = math.ceil(#v167 / a377)
                parent17.Size = UDim2.new(1, 0, 0, ((ceilingValue * (a378 + 2)) + 36) + 8)
            end

            local function setButton(a389, udim: UDim)
                --[[
                  name: setButton
                  line: 799
                  upvalues:
                    parent18 (copy, index: 1)
                    v188 (copy, index: 2)
                    v187 (copy, index: 3)
                    ui10 (copy, index: 4)
                    udim2FromOffset (copy, index: 5)
                ]]
                parent18.Size = UDim2.new(udim, UDim.new(0, a389 + 26))
                v188.Instance.Size = UDim2.new(1, 0, 0, a389)
                v187.Position = UDim2.new(0.5, 0, 0, (math.floor(a389 * 0.55)))
                ui10.Position = udim2FromOffset(0, a389 + 8)
            end

            local function layout()
                --[[
                  name: layout
                  line: 806
                  upvalues:
                    ui (copy, index: 1)
                    v56 (copy, index: 2)
                    udim2FromOffset (copy, index: 3)
                    v57 (copy, index: 4)
                    parent3 (copy, index: 5)
                    parent15 (copy, index: 6)
                    scaleObj (copy, index: 7)
                    v153 (copy, index: 8)
                    placeRows (copy, index: 9)
                    setButton (copy, index: 10)
                    v188 (copy, index: 11)
                    maxValue2 (ref,  index: 12)
                    parent16 (copy, index: 13)
                    fitTitle (copy, index: 14)
                    ui9 (copy, index: 15)
                ]]
                local v392
                local textSize
                local v394 = ui.CanvasSize()
                local v395 = ui.TopInset()
                local compact = ui.Compact

                if compact then
                    v392 = math.max(340, v394.X - 24)
                else
                    v392 = math.min(v394.X - 24, 1000)
                end

                local v397 = v394.Y - v395
                local v398 = compact and 12 or 40
                local flooredValue = math.floor((math.clamp(v397 - v398, 380, 660)))
                v56.Holder.Size = udim2FromOffset(v392, flooredValue)
                v56.Subtitle.Visible = true
                local subtitle = v56.Subtitle

                if compact then
                    textSize = 14
                else
                    textSize = 17
                end

                subtitle.TextSize = textSize
                v57.Place(v56)
                v56.Refit()
                local v401 = v392 - 44
                local v402 = flooredValue - 80 - 32
                local y = v394.Y
                local v404 = v394.X * 0.9 < y
                local v405 = compact and 56 or 66
                parent3.AnchorPoint = Vector2.zero
                parent15.AnchorPoint = Vector2.zero

                if v404 then
                    local flooredValue2 = math.floor((math.min(v401, v402 * 0.5)))
                    local v407 = math.min(v401, 560)
                    parent3.Position = udim2FromOffset(math.floor((v401 - flooredValue2) / 2), 0)
                    parent3.Size = udim2FromOffset(flooredValue2, flooredValue2)
                    scaleObj.Scale = (flooredValue2 - 16) / 520
                    parent15.Position = udim2FromOffset(math.floor((v401 - v407) / 2), flooredValue2 + 14)
                    parent15.Size = udim2FromOffset(v407, (v402 - flooredValue2) - 14)
                    v153.Padding = UDim.new(0, 8)
                    placeRows(2, 38, v407, 30, 15)
                elseif compact then
                    local v408
                    local flooredValue3 = math.floor((math.min(v402, v401 * 0.48)))
                    local v410 = v401 - flooredValue3 - 24
                    parent3.Position = udim2FromOffset(0, 0)
                    parent3.Size = udim2FromOffset(flooredValue3, flooredValue3)
                    scaleObj.Scale = (flooredValue3 - 12) / 520
                    parent15.Position = udim2FromOffset(flooredValue3 + 24, 0)
                    parent15.Size = udim2FromOffset(v410, v402)
                    v153.Padding = UDim.new(0, 10)

                    if not (520 <= v410) then
                        v408 = 1
                    else
                        v408 = 2
                    end

                    placeRows(v408, 42, v410, 32, 16)
                else
                    local flooredValue4 = math.floor((math.min(v402, (v401 - 360) - 28)))
                    local v412 = math.min(400, (v401 - flooredValue4) - 28)
                    local flooredValue5 = math.floor((v402 - flooredValue4) / 2)
                    parent3.Position = udim2FromOffset(0, flooredValue5)
                    parent3.Size = udim2FromOffset(flooredValue4, flooredValue4)
                    scaleObj.Scale = (flooredValue4 - 20) / 520
                    parent15.Position = udim2FromOffset(flooredValue4 + 28, flooredValue5)
                    parent15.Size = udim2FromOffset(v412, flooredValue4)
                    v153.Padding = UDim.new(0, 12)
                    placeRows(1, 40, v412, 32, 17)
                end

                setButton(v405, UDim.new(1, 0))
                v188.Label.TextSize = compact and 26 or 30
                maxValue2 = compact and 34 or 38
                local newUDim2 = UDim2.new
                local v415 = compact and 40 or 46
                parent16.Size = newUDim2(1, 0, 0, v415)
                fitTitle()
                ui9.TextSize = compact and 16 or 18
            end

            ui.LayoutChanged:Connect(
                function()
                    --[[
                      line: 864
                      upvalues:
                        v56 (copy, index: 1)
                        layout (copy, index: 2)
                    ]]
                    if v56.Root.Visible then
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
                          line: 871
                          upvalues:
                            layout (copy, index: 1)
                            v56 (copy, index: 2)
                            v57 (copy, index: 3)
                            wallet (copy, index: 4)
                            paint (copy, index: 5)
                        ]]
                        layout()
                        v56:Open()
                        v57.Set("tickets", wallet.Shown("tickets"), true)
                        paint()
                    end),
                    close = (function(a416)
                        --[[
                          name: close
                          line: 877
                          upvalues:
                            count (ref,  index: 1)
                            spinning (ref,  index: 2)
                            v192 (ref,  index: 3)
                            v242 (ref,  index: 4)
                            wallet (copy, index: 5)
                            v56 (copy, index: 6)
                        ]]
                        count += 1
                        spinning = false

                        if v192 then
                            v192 = false

                            if v242 then
                                v242.root.Visible = false
                            end
                        end

                        wallet.Hold("tickets", nil)
                        v56:Close(a416)
                    end),
                    select = (function()
                        --[[
                          name: select
                          line: 891
                          upvalues:
                            v192 (ref,  index: 1)
                            v242 (ref,  index: 2)
                            v188 (copy, index: 3)
                        ]]
                        if v192 and v242 and v242.collect then
                            return v242.collect.Instance
                        end

                        return v188.Instance
                    end)
                }
            )
        end

        if runService:IsStudio() and a10.Debug then
            a10.Debug.wheel = function(a417, a418)
                --[[
                  line: 900
                  upvalues:
                    maxValue (copy, index: 1)
                    v192 (ref,  index: 2)
                    v242 (ref,  index: 3)
                    count (ref,  index: 4)
                    spinning (ref,  index: 5)
                    spinTo (copy, index: 6)
                    segments (copy, index: 7)
                    a10 (copy, index: 8)
                    v133 (ref,  index: 9)
                    wallet (copy, index: 10)
                    art (copy, index: 11)
                ]]
                if a417 ~= "demo" then
                    a10.MenuManager.Open("Wheel")
                    return {angle = v133, spinning = spinning, spins = wallet.Spins(), art = art}
                end

                local clampedValue = math.clamp((tonumber(a418) or 1), 1, maxValue)

                if v192 then
                    v192 = false

                    if v242 then
                        v242.root.Visible = false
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