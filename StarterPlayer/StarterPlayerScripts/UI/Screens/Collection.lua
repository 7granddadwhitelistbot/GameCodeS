local runService = game:GetService("RunService")
local textChatService = game:GetService("TextChatService")
local starterGui = game:GetService("StarterGui")
local guiService = game:GetService("GuiService")
local Unlocks = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Unlocks"))
local RankArt = require(script.Parent.Parent.RankArt)
local v7 = {}
local v8 = nil

local function hideChat()
    --[[
      name: hideChat
      line: 41
      upvalues:
        v8 (ref,  index: 1)
        textChatService (copy, index: 2)
        starterGui (copy, index: 3)
    ]]
    if v8 then
        return
    end

    local v10 = {}

    pcall(
        function()
            --[[
              line: 46
              upvalues:
                textChatService (copy, index: 1)
                v10 (copy, index: 2)
                starterGui (copy, index: 3)
            ]]
            if textChatService.ChatVersion ~= Enum.ChatVersion.TextChatService then
                v10.core = starterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat)
                starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
            else
                local chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration")
                local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

                if chatWindowConfiguration then
                    v10.window = chatWindowConfiguration.Enabled
                    chatWindowConfiguration.Enabled = false
                end

                if chatInputBarConfiguration then
                    v10.bar = chatInputBarConfiguration.Enabled
                    chatInputBarConfiguration.Enabled = false
                end
            end
        end
    )

    v8 = v10
end

local function restoreChat()
    --[[
      name: restoreChat
      line: 65
      upvalues:
        v8 (ref,  index: 1)
        textChatService (copy, index: 2)
        starterGui (copy, index: 3)
    ]]
    local v14 = v8
    if not v14 then
        return
    end

    v8 = nil

    pcall(
        function()
            --[[
              line: 71
              upvalues:
                textChatService (copy, index: 1)
                v14 (copy, index: 2)
                starterGui (copy, index: 3)
            ]]
            local chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration")
            local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

            if chatWindowConfiguration and v14.window ~= nil then
                chatWindowConfiguration.Enabled = v14.window
            end

            if chatInputBarConfiguration and v14.bar ~= nil then
                chatInputBarConfiguration.Enabled = v14.bar
            end

            if v14.core ~= nil then
                starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, v14.core)
            end
        end
    )
end

local function hex(a18)
    --[[
      name: hex
      line: 86
    ]]
    return string.format("#%02X%02X%02X", math.floor((a18.R * 255) + 0.5), math.floor((a18.G * 255) + 0.5), (math.floor((a18.B * 255) + 0.5)))
end

function v7.Init(a19)
    --[[
      name: Init
      line: 90
      upvalues:
        Unlocks (copy, index: 1)
        guiService (copy, index: 2)
        RankArt (copy, index: 3)
        runService (copy, index: 4)
        hex (copy, index: 5)
        v8 (ref,  index: 6)
        textChatService (copy, index: 7)
        starterGui (copy, index: 8)
        restoreChat (copy, index: 9)
    ]]
    local ui = a19.UI
    local theme = a19.Theme
    local state = a19.State
    local weaponInfo = a19.WeaponInfo
    local weaponIcon = a19.WeaponIcon
    local economy = a19.Economy
    local colors = theme.Colors
    local fonts = theme.Fonts
    local udim2FromOffset = UDim2.fromOffset
    local maxLevel = economy.MAX_LEVEL
    local success = colors.Success
    local gold = colors.Gold
    local textMuted = colors.TextMuted
    local formattedText = string.format("#%02X%02X%02X", math.floor((textMuted.R * 255) + 0.5), math.floor((textMuted.G * 255) + 0.5), (math.floor((textMuted.B * 255) + 0.5)))
    local v34 = theme.Lighten(success, 0.15)
    local formattedText2 = string.format("#%02X%02X%02X", math.floor((v34.R * 255) + 0.5), math.floor((v34.G * 255) + 0.5), (math.floor((v34.B * 255) + 0.5)))
    v34 = string.format("#%02X%02X%02X", math.floor((gold.R * 255) + 0.5), math.floor((gold.G * 255) + 0.5), (math.floor((gold.B * 255) + 0.5)))

    do
        local function catOf(a37)
            --[[
              name: catOf
              line: 104
              upvalues:
                economy (copy, index: 1)
            ]]
            return economy.CategoryColor(a37)
        end
    end

    do
        local function catWord(a39)
            --[[
              name: catWord
              line: 107
              upvalues:
                weaponInfo (copy, index: 1)
            ]]
            local text
            local v41 = weaponInfo.Get(a39)
            local stringUpper = string.upper

            if v41 then
                text = weaponInfo.CATEGORY_SINGULAR[v41.category] or ""
            else
                text = ""
            end

            return stringUpper(text)
        end
    end

    do
        local function tint(startValue, a45)
            --[[
              name: tint
              line: 111
              upvalues:
                colors (copy, index: 1)
            ]]
            return ColorSequence.new(startValue:Lerp(colors.Panel, 1 - a45), colors.PanelHi:Lerp(colors.Panel, 0.6))
        end
    end

    local function pct(a47: number)
        --[[
          name: pct
          line: 114
        ]]
        return string.format("+%d%%", a47)
    end

    local function stateOf(a49)
        --[[
          name: stateOf
          line: 118
          upvalues:
            economy (copy, index: 1)
        ]]
        if economy.Level(a49) <= 0 then
            return "locked"
        end

        local _, _, v52 = economy.Progress(a49)

        if v52 ~= "max" then
            if economy.CanUpgrade(a49) then
                return "ready"
            end

            return "owned"
        end

        if economy.MaxLevel(a49) <= 1 then
            return "fixed"
        end

        return "max"
    end

    local v53 = ui.Window(
        {
            Name = "Collection",
            Title = "COLLECTION",
            HeaderHeight = 80,
            OpenSound = "Armory_Open",
            Subtitle = string.format("Win matches to find shards  ·  Shards unlock items and upgrade them (max +%d%%)", economy.MaxBonusPercent()),
            Size = UDim2.fromOffset(1180, 720),
            Parent = a19.Canvas.Menus,
            OnCloseRequested = (function()
                --[[
                  name: OnCloseRequested
                  line: 140
                  upvalues:
                    a19 (copy, index: 1)
                ]]
                a19.MenuManager.Close("Collection")
            end)
        }
    )
    local content = v53.Content
    local ui2 = ui.new("TextLabel", {Name = "Summary", Text = "", RichText = true, TextSize = 16, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -(ui.WindowCloseSize() + 34), 0, 22), Size = udim2FromOffset(420, 24), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Right, Parent = v53.Header})
    local selectionImageObject = ui.new("Frame", {Name = "CollectionSelection", Size = UDim2.fromScale(1, 1), ui.Corner(14), ui.Stroke(colors.Accent, 3, 0)})
    local parent = ui.Panel({Name = "Detail", BackgroundTransparency = 0.06, Size = udim2FromOffset(360, 500), Radius = UDim.new(0, 14), Parent = content})
    local uiGradient = parent:FindFirstChildOfClass("UIGradient")
    local uiStroke = parent:FindFirstChildOfClass("UIStroke")
    local parent2 = ui.new("Frame", {Name = "Preview", Size = udim2FromOffset(320, 220), BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, (ui.Corner(12)), Parent = parent})
    local v61 = ui.Gradient(colors.Accent, colors.Panel, 115)
    v61.Parent = parent2
    local v62 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.1, 1.3), ImageColor3 = colors.Accent, Parent = parent2})
    local ui3 = ui.new("Frame", {Name = "Icon", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.52), Size = UDim2.fromScale(0.86, 0.86), Parent = parent2})
    local ui4 = ui.new("Frame", {Name = "Flash", Size = UDim2.fromScale(1, 1), BackgroundColor3 = gold, BackgroundTransparency = 1, ZIndex = 5, (ui.Corner(12)), Parent = parent2})
    local v65 = ui.Image(ui.Assets.Fx.Ring, {Name = "Ring", ImageTransparency = 1, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.52), Size = udim2FromOffset(60, 60), ImageColor3 = gold, Parent = parent2})
    local parent3 = ui.new("Frame", {Name = "Burst", ZIndex = 7, Size = UDim2.fromScale(1, 1), Parent = parent2})
    local v67 = ui.DisplayText({Name = "LevelSlam", Text = "", TextSize = 52, StrokeThickness = 3, ZIndex = 8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, 0, 0, 60), TextColor3 = gold, Parent = parent2})
    v67.Visible = false
    local parent4 = ui.new("Frame", {Name = "Level", Position = udim2FromOffset(10, 10), Size = udim2FromOffset(76, 34), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.2, ZIndex = 9, (ui.Corner(theme.Radius.Pill)), Parent = parent2})
    local v69 = ui.Stroke(colors.Stroke, 1, 0.8)
    v69.Parent = parent4
    local ui5 = ui.new("TextLabel", {Name = "Lv", Text = "LV", TextSize = 14, ZIndex = 9, Position = udim2FromOffset(12, 0), Size = udim2FromOffset(22, 34), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent4})
    local parent5 = ui.new("Frame", {Name = "Num", ClipsDescendants = true, ZIndex = 9, Position = udim2FromOffset(36, 2), Size = udim2FromOffset(30, 30), Parent = parent4})
    local ui6 = ui.new("TextLabel", {Name = "A", Text = "1", TextSize = 24, ZIndex = 9, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent5})
    local ui7 = ui.new("TextLabel", {Name = "B", Text = "", TextSize = 24, ZIndex = 9, Position = UDim2.fromScale(0, 1), Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, TextColor3 = gold, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent5})
    local parent6 = ui.new("Frame", {Name = "Lock", Position = udim2FromOffset(10, 10), Size = udim2FromOffset(36, 36), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.2, ZIndex = 9, (ui.Corner(theme.Radius.Pill)), Parent = parent2})
    ui.Image(ui.Assets.Icons.Lock, {ZIndex = 9, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(18, 18), ImageColor3 = colors.TextDim, Parent = parent6})
    local parent7 = ui.new("TextLabel", {Name = "ItemName", Text = "", TextSize = 30, TextScaled = true, FontFace = fonts.Display, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, Parent = parent})
    local ui8 = ui.new("UITextSizeConstraint", {MaxTextSize = 30, MinTextSize = 14, Parent = parent7})
    local ui9 = ui.new("TextLabel", {Name = "Sub", Text = "", RichText = true, TextSize = 14, FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent})
    local ui10 = ui.new("TextLabel", {Name = "BarCaption", Text = "SHARDS", TextSize = 12, FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent})
    local ui11 = ui.new("TextLabel", {Name = "BarGoal", Text = "", TextSize = 12, FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent})
    local v80 = ui.Bar({Name = "Shards", Stroke = false, Size = udim2FromOffset(300, 24), Color = colors.Accent, Parent = parent})
    local parent8 = ui.new("TextLabel", {Name = "Count", Text = "", TextSize = 16, ZIndex = 3, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, Parent = v80.Frame})
    ui.TextStroke(colors.Void, 1.5, 0.35).Parent = parent8
    local ui12 = ui.new("Frame", {Name = "Divider", BackgroundTransparency = 0.9, BackgroundColor3 = colors.Text, Size = udim2FromOffset(300, 1), Parent = parent})
    local ui13 = ui.new("TextLabel", {Name = "BonusCaption", Text = "DAMAGE BONUS", TextSize = 12, FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent})
    local parent9 = ui.new("Frame", {Name = "Bonus", Size = udim2FromOffset(300, 36), (ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent})
    local ui14 = ui.new("TextLabel", {Name = "Now", Text = "+0%", TextSize = 32, LayoutOrder = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), FontFace = fonts.Display, Parent = parent9})
    local v86 = ui.Icon("chevRight", 18, colors.TextMuted, {LayoutOrder = 2, Parent = parent9})
    local ui15 = ui.new("TextLabel", {Name = "Next", Text = "+2%", TextSize = 32, LayoutOrder = 3, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), FontFace = fonts.Display, TextColor3 = theme.Lighten(success, 0.15), Parent = parent9})
    local ui16 = ui.new("TextLabel", {Name = "Word", AutoLocalize = false, Text = "damage", TextSize = 16, LayoutOrder = 4, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), FontFace = fonts.Bold, TextColor3 = colors.TextDim, Parent = parent9})
    local v89 = ui.CountUp(
        ui14,
        function(a90: number)
            --[[
              line: 303
              upvalues:
                pct (copy, index: 1)
            ]]
            return pct(a90)
        end,
        0.6
    )
    local v91 = ui.CountUp(
        ui15,
        function(a92: number)
            --[[
              line: 306
              upvalues:
                pct (copy, index: 1)
            ]]
            return pct(a92)
        end,
        0.6
    )
    local parent10 = ui.new("Frame", {Name = "Pips", Size = udim2FromOffset(300, 10), (ui.List(Enum.FillDirection.Horizontal, 6, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent})
    local v94 = {}

    for layoutOrder = 1, maxLevel do
        v94[layoutOrder] = ui.new("Frame", {Name = "Pip" .. layoutOrder, Size = udim2FromOffset(40, 8), BackgroundColor3 = colors.Inset, LayoutOrder = layoutOrder, (ui.Corner(theme.Radius.Pill)), Parent = parent10})
    end

    local ui17 = ui.new("TextLabel", {AutoLocalize = false, Name = "Note", Text = "", TextSize = 14, TextWrapped = true, FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = parent})
    local parent11 = ui.new("Frame", {Name = "ActionBox", Size = udim2FromOffset(300, 56), Parent = parent})
    local scaleObj = ui.GetScaleObj(parent11, "Pulse")
    local v99 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.55), Size = UDim2.new(1, 60, 2.4, 0), ImageColor3 = success, Parent = parent11})
    local v100 = ui.Button({Name = "Action", Text = "UPGRADE", TextSize = 21, Style = "Success", Radius = 12, PassInput = true, Size = UDim2.fromScale(1, 1), Parent = parent11})
    v100.Label.RichText = true
    local ui18 = ui.new("TextLabel", {Name = "ActionNote", Text = "", AutoLocalize = false, RichText = true, TextSize = 13, FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, Parent = parent})
    local skins = a19.Skins
    local data = skins.Data
    local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
    local parent12 = ui.new("Frame", {Name = "Skins", Visible = false, Parent = parent})
    local ui19 = ui.new("TextLabel", {Name = "Caption", AutoLocalize = false, RichText = true, Text = "", TextSize = 12, Size = UDim2.new(1, 0, 0, 16), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent12})
    local parent13 = ui.new("Frame", {Name = "Chips", Position = udim2FromOffset(0, 20), Size = UDim2.new(1, 0, 0, 58), (ui.List(Enum.FillDirection.Horizontal, 8, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)), Parent = parent12})
    local ui20 = ui.new("TextLabel", {Name = "Info", AutoLocalize = false, RichText = true, Text = "", TextSize = 13, FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent12})
    local parent14 = ui.new("TextButton", {Name = "Where", AnchorPoint = Vector2.new(1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = "", Visible = false, (ui.List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent12})
    parent14.SelectionImageObject = selectionImageObject
    local ui21 = ui.new("TextLabel", {Name = "Text", Text = "", TextSize = 13, LayoutOrder = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Heavy, TextColor3 = SkinArt.KEY_GOLD, Parent = parent14})
    ui.Icon("chevRight", 12, SkinArt.KEY_GOLD, {LayoutOrder = 2, Parent = parent14})
    local parent15 = ui.new("TextButton", {Name = "Open", Size = UDim2.fromScale(1, 1), Text = "", AutoButtonColor = false, BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 4, (ui.Corner(14)), Parent = parent12})
    parent15.SelectionImageObject = selectionImageObject

    local v112 = ui.Gradient(Color3.new(1, 1, 1), Color3.new(1, 1, 1), 0)
    v112.Parent = parent15

    local v113 = ui.Stroke(colors.Stroke, 1.5, 0.5)
    v113.Parent = parent15
    local v114 = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.5, ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.2, 0.5), Size = UDim2.fromScale(0.7, 1.6), Parent = parent15})
    local ui22 = ui.new("Frame", {Name = "Icon", ZIndex = 5, Position = UDim2.new(0, 6, 0, 4), Size = UDim2.new(0.42, 0, 1, -8), Parent = parent15})
    ui.new("TextLabel", {Name = "Title", Text = "SKINS", TextSize = 24, ZIndex = 5, Position = UDim2.new(0.44, 4, 0.5, -30), Size = UDim2.new(0.56, -40, 0, 26), FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent15})
    local ui23 = ui.new("TextLabel", {Name = "Equipped", AutoLocalize = false, RichText = true, Text = "", TextSize = 13, ZIndex = 5, Position = UDim2.new(0.44, 4, 0.5, -2), Size = UDim2.new(0.56, -40, 0, 16), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent15})
    local ui24 = ui.new("TextLabel", {Name = "Count", Text = "", TextSize = 12, ZIndex = 5, Position = UDim2.new(0.44, 4, 0.5, 16), Size = UDim2.new(0.56, -40, 0, 14), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent15})
    ui.Icon("chevRight", 18, colors.Text, {ZIndex = 5, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Parent = parent15})
    local scaleObj2 = ui.GetScaleObj(parent15, "Hover")
    local weapon = nil

    parent15.MouseEnter:Connect(
        function()
            --[[
              line: 393
              upvalues:
                ui (copy, index: 1)
                a19 (copy, index: 2)
                scaleObj2 (copy, index: 3)
            ]]
            if not ui.Touch then
                a19.Sounds.Play("Hover")
                local v120 = {Scale = 1.03}
                ui.Tween(scaleObj2, TweenInfo.new(0.15, Enum.EasingStyle.Back), v120)
            end
        end
    )

    parent15.MouseLeave:Connect(
        function()
            --[[
              line: 399
              upvalues:
                ui (copy, index: 1)
                scaleObj2 (copy, index: 2)
            ]]
            local v121 = {Scale = 1}
            ui.Tween(scaleObj2, TweenInfo.new(0.15), v121)
        end
    )

    parent15.Activated:Connect(
        function()
            --[[
              line: 402
              upvalues:
                weapon (ref,  index: 1)
                a19 (copy, index: 2)
            ]]
            if weapon then
                a19.Sounds.Play("Click")
                a19.MenuManager.Open("Skins", {weapon = weapon})
            end
        end
    )

    do
        local parent16 = ui.new("Folder", {Name = "OldRow"})

        for _, v124 in {ui19, parent13, ui20, parent14} do
            do
                local v125 = v124
                v125.Parent = parent16
            end
        end
    end

    do
        local v126 = {}
        local v127 = nil
        local id = nil
        local v129 = 58
        local parent17 = ui.new("ScrollingFrame", {Name = "Grid", ScrollBarThickness = 5, ScrollBarImageTransparency = 0.4, AutomaticCanvasSize = Enum.AutomaticSize.None, ScrollBarImageColor3 = colors.TextMuted, Parent = content})
        local v131 = 900

        do
            local function screenPerDesign()
                --[[
                  name: screenPerDesign
                  line: 428
                  upvalues:
                    parent17 (copy, index: 1)
                    v131 (ref,  index: 2)
                ]]
                return (math.max(parent17.AbsoluteSize.X / math.max(v131, 1), 0.01))
            end
        end

        local function makeHeader(name: string, backgroundColor3, parent)
            --[[
              name: makeHeader
              line: 434
              upvalues:
                ui (copy, index: 1)
                udim2FromOffset (copy, index: 2)
                fonts (copy, index: 3)
                colors (copy, index: 4)
            ]]
            local ui2 = ui.new("Frame", {Name = name, Size = UDim2.new(1, -8, 0, 34), Parent = parent})
            ui.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Parent = ui2})
            ui.new("UIPadding", {PaddingLeft = UDim.new(0, 4), Parent = ui2})
            local tick = ui.new("Frame", {Name = "Bar", BackgroundColor3 = backgroundColor3, Size = udim2FromOffset(4, 18), LayoutOrder = 0, (ui.Corner(2)), Parent = ui2})
            local title = ui.new("TextLabel", {Name = "Text", Text = "", RichText = true, TextSize = 16, LayoutOrder = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, Parent = ui2})
            local sub = ui.new("TextLabel", {Name = "Sub", Text = "", TextSize = 14, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, Parent = ui2})

            return {frame = ui2, tick = tick, title = title, sub = sub}
        end

        local v141 = {"owned", "locked"}
        local v142 = {owned = makeHeader("Section_owned", colors.Accent, parent17), locked = makeHeader("Section_locked", colors.TextMuted, parent17)}
        v142.owned.sub.Text = string.format("level up with shards  ·  +%d%% per level", (math.floor((economy.BONUS_PER_LEVEL * 100) + 0.5)))
        v142.locked.sub.Text = "find shards in drops to unlock"
        local parent18 = ui.new("Frame", {Name = "Shop", Visible = false, Size = UDim2.new(1, -12, 0, 104), Parent = parent17})
        ui.Panel({Name = "Bg", BackgroundTransparency = 0.05, StrokeTransparency = 0.6, Size = UDim2.fromScale(1, 1), Radius = UDim.new(0, 14), TopColor = gold:Lerp(colors.Panel, 0.8), BottomColor = gold:Lerp(colors.PanelLo, 0.92), StrokeColor = gold, Parent = parent18})
        local parent19 = ui.new("Frame", {Name = "Emblem", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0), Size = udim2FromOffset(76, 76), Parent = parent18})
        ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.55, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1.7, 1.7), ImageColor3 = gold, Parent = parent19})

        do
            local parent20 = ui.new("Frame", {Name = "Gem", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.66, 0.66), Rotation = 45, BackgroundColor3 = Color3.new(1, 1, 1), ui.Corner(10), ui.Gradient(Color3.fromRGB(255, 214, 110), Color3.fromRGB(214, 138, 20), 90), (ui.Stroke(Color3.fromRGB(255, 230, 160), 2, 0.3)), Parent = parent19})
            ui.new("Frame", {Name = "Facet", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.62, 0.62), BackgroundColor3 = Color3.fromRGB(255, 226, 150), BackgroundTransparency = 0.55, (ui.Corner(6)), Parent = parent20})
        end

        ui.Image(ui.Assets.Icons.Star, {Name = "Star", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(26, 26), ImageColor3 = Color3.fromRGB(120, 70, 8), Parent = parent19})
        local ui25 = ui.new("TextLabel", {Name = "Title", Text = "GOLDEN DROP", TextSize = 24, Position = udim2FromOffset(104, 18), Size = udim2FromOffset(300, 28), FontFace = fonts.Display, TextColor3 = gold, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent18})
        local ui26 = ui.new("TextLabel", {Name = "Line", Text = "", TextSize = 14, TextWrapped = true, Position = udim2FromOffset(104, 48), Size = udim2FromOffset(300, 40), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = parent18})
        local parent21 = ui.new("Frame", {Name = "Buttons", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = udim2FromOffset(470, 50), (ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = parent18})
        local v149 = ui.Button({Name = "Odds", Text = "VIEW ODDS", TextSize = 15, Style = "Dark", Radius = 10, LayoutOrder = 1, Size = udim2FromOffset(122, 46), Parent = parent21})
        local v150 = ui.Button({Name = "Buy1", Text = "", TextSize = 16, Style = "Success", Radius = 10, LayoutOrder = 2, Size = udim2FromOffset(150, 46), Parent = parent21})
        local v151 = ui.Button({Name = "Buy5", Text = "", TextSize = 16, Style = "Success", Radius = 10, LayoutOrder = 3, Size = udim2FromOffset(166, 46), Parent = parent21})
        v150.Label.RichText = true
        v151.Label.RichText = true
        local v152 = ui.Pill("", gold, {Name = "Save", Height = 20, TextSize = 11, Transparency = 0, PadX = 7, ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, -1), TextColor = colors.TextDark})
        v152.Parent = v151.Instance
        local color3 = Color3.fromRGB(245, 52, 64)
        local v154 = ui.Pill("", color3, {Name = "Sale", Height = 22, TextSize = 12, Transparency = 0, PadX = 8, ZIndex = 3, Visible = false, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, -1)})
        v154.Parent = v150.Instance
        local ancestor = ui.new("TextButton", {Name = "Odds", BackgroundTransparency = 0.35, Visible = false, Selectable = false, ZIndex = 20, Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, Parent = v53.Body})
        ui.Corner(UDim.new(0, 16)).Parent = ancestor
        local parent22 = ui.Panel({Name = "Card", BackgroundTransparency = 0.02, StrokeTransparency = 0.6, ZIndex = 21, Active = true, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(560, 420), Radius = UDim.new(0, 16), StrokeColor = gold, Parent = ancestor})
        local scaleObj3 = ui.GetScaleObj(parent22, "FitScale")
        ui.new("TextLabel", {Name = "Title", Text = "GOLDEN DROP ODDS", TextSize = 26, ZIndex = 22, Position = udim2FromOffset(24, 18), Size = UDim2.new(1, -90, 0, 30), FontFace = fonts.Display, TextColor3 = gold, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent22})
        local ui27 = ui.new("TextLabel", {Name = "Sub", Text = "", TextSize = 14, ZIndex = 22, Position = udim2FromOffset(24, 50), Size = UDim2.new(1, -48, 0, 18), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent22})
        local v159 = ui.IconButton({Name = "Close", IconName = "cross", Sound = "Close", ZIndex = 23, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 14), Size = udim2FromOffset(44, 44), Color = colors.Raised, HoverColor = colors.Danger, Parent = parent22})
        local parent23 = ui.new("ScrollingFrame", {Name = "List", Position = udim2FromOffset(24, 80), Size = UDim2.new(1, -48, 1, -164), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 4, ScrollBarImageColor3 = colors.TextMuted, ZIndex = 22, (ui.List(Enum.FillDirection.Vertical, 2, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Top)), Parent = parent22})
        local parent24 = ui.new("Frame", {Name = "Buy", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -18), Size = UDim2.new(1, -48, 0, 50), ZIndex = 22, (ui.List(Enum.FillDirection.Horizontal, 12, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = parent22})
        local v162 = ui.Button({Name = "Buy1", Text = "", TextSize = 17, Style = "Success", Radius = 10, ZIndex = 23, LayoutOrder = 1, Size = udim2FromOffset(220, 48), Parent = parent24})
        local v163 = ui.Button({Name = "Buy5", Text = "", TextSize = 17, Style = "Success", Radius = 10, ZIndex = 23, LayoutOrder = 2, Size = udim2FromOffset(220, 48), Parent = parent24})
        v162.Label.RichText = true
        v163.Label.RichText = true

        local function oddsValue(a165)
            --[[
              name: oddsValue
              line: 602
            ]]
            for _, v167 in {"value", "text"} do
                if type(a165[v167]) == "string" and string.find(a165[v167], "%%") then
                    return a165[v167]
                end
            end

            local v168 = a165.chance
                or a165.p
                or a165.probability
                or a165.percent
                or a165.odds
                or a165.weight

            if type(v168) ~= "number" then
                return nil
            end

            local v169 = a165.percent ~= nil and type(a165.percent) == "number"
            local v170 = if not v169 and not (1 < v168) then v168 * 100 else v168

            if 0 < v170 and v170 < 0.1 then
                return "<0.1%"
            end

            if not (math.abs(v170 - math.floor(v170 + 0.5)) < 0.05) then
                return (string.format("%.1f%%", v170))
            end

            return (string.format("%d%%", (math.floor(v170 + 0.5))))
        end

        local function oddsLabel(a172)
            --[[
              name: oddsLabel
              line: 619
              upvalues:
                weaponInfo (copy, index: 1)
            ]]
            local v173 = type(a172.item) == "string" and a172.item
                or type(a172.id) == "string" and weaponInfo.Get(a172.id) and a172.id
                or nil

            if v173 and weaponInfo.Get(v173) then
                return weaponInfo.Name(v173)
            end

            for _, v175 in {"label", "name", "text", "kind", "title"} do
                if type(a172[v175]) == "string" then
                    return a172[v175]
                end
            end

            return "?"
        end

        local function addOddsRow(a177: string, text, text2, layoutOrder: number, a181)
            --[[
              name: addOddsRow
              line: 631
              upvalues:
                ui (copy, index: 1)
                parent23 (copy, index: 2)
                fonts (copy, index: 3)
                colors (copy, index: 4)
                a19 (copy, index: 5)
                formattedText (copy, index: 6)
                gold (copy, index: 7)
            ]]
            local v182
            local v183 = a177 ~= "title" and (a177 ~= "note" and 28 or 0) or 34
            local parent = ui.new("Frame", {ZIndex = 22, Name = "Row" .. layoutOrder, Size = UDim2.new(1, -8, 0, v183), LayoutOrder = layoutOrder, Parent = parent23})

            if a177 == "note" then
                parent.AutomaticSize = Enum.AutomaticSize.Y
                ui.new("TextLabel", {TextSize = 13, TextWrapped = true, ZIndex = 22, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = text, FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent})

                return
            end

            local newUi = ui.new
            local v186 = "TextLabel"
            local v187 = {AutoLocalize = false, RichText = true, ZIndex = 22, Size = UDim2.new(1, -150, 1, 0)}
            local t = a19.Loc.T

            if a177 ~= "title" then
                v182 = if a181 then string.format("%s  <font size=\"12\" color=\"%s\">%s</font>", text, formattedText, a181) else text
            else
                v182 = string.upper(text)
            end

            v187.Text = t(v182)
            v187.FontFace = if a177 == "title" then fonts.Heavy else fonts.Bold
            v187.TextSize = a177 ~= "title" and 16 or 14
            v187.TextColor3 = if a177 == "title" then colors.TextMuted else colors.Text
            v187.TextXAlignment = Enum.TextXAlignment.Left
            v187.TextYAlignment = if a177 == "title" then Enum.TextYAlignment.Bottom else Enum.TextYAlignment.Center
            v187.TextTruncate = Enum.TextTruncate.AtEnd
            v187.Parent = parent
            newUi(v186, v187)

            if text2 then
                ui.new("TextLabel", {TextSize = 17, ZIndex = 22, AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.new(0, 150, 1, 0), Text = text2, FontFace = fonts.Display, TextColor3 = gold, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent})
            end

            if a177 == "row" then
                ui.new("Frame", {BackgroundTransparency = 0.93, ZIndex = 22, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = colors.Text, Parent = parent})
            end
        end

        local function buildOdds()
            --[[
              name: buildOdds
              line: 683
              upvalues:
                parent23 (copy, index: 1)
                addOddsRow (copy, index: 2)
                oddsLabel (copy, index: 3)
                oddsValue (copy, index: 4)
                economy (copy, index: 5)
                weaponInfo (copy, index: 6)
            ]]
            for _, child in parent23:GetChildren() do
                if child:IsA("Frame") then
                    child:Destroy()
                end
            end

            local v192 = 0
            local v193 = 0

            local function walk(a195, a196: number)
                --[[
                  name: walk
                  line: 691
                  upvalues:
                    v192 (ref,  index: 1)
                    addOddsRow (copy, index: 2)
                    oddsLabel (copy, index: 3)
                    walk (copy, index: 4)
                    oddsValue (copy, index: 5)
                    v193 (ref,  index: 6)
                ]]
                for _, v198 in a195 do
                    if type(v198) == "table" then
                        local v199 = type(v198.rows) == "table" and v198.rows
                            or type(v198.items) == "table" and v198.items
                            or type(v198.odds) == "table" and v198.odds
                            or type(v198.entries) == "table" and v198.entries
                            or nil

                        if v199 and a196 < 2 then
                            v192 += 1
                            addOddsRow("title", oddsLabel(v198), nil, v192)
                            walk(v199, a196 + 1)

                            if type(v198.note) == "string" then
                                v192 += 1
                                addOddsRow("note", v198.note, nil, v192)
                            end
                        else
                            local text = oddsValue(v198)
                            v192 += 1

                            if text then
                                v193 += 1
                                addOddsRow("row", oddsLabel(v198), text, v192)
                            elseif type(v198.note) == "string" or type(v198.text) == "string" then
                                addOddsRow("note", (v198.note or v198.text), nil, v192)
                            end
                        end
                    end
                end
            end

            local v201 = economy.Odds("golden")
            local v202 = economy.DropInfo("golden")

            if type(v201) ~= "table" or type(v201.items) ~= "table" then
                walk(v201, 0)
            else
                local function fmt(chance)
                    --[[
                      name: fmt
                      line: 722
                      upvalues:
                        oddsValue (copy, index: 1)
                    ]]
                    return oddsValue({chance = chance}) or "0%"
                end

                v192 += 1
                addOddsRow("title", "Every Golden Drop", nil, v192)

                if type(v202.stacks) == "number" and type(v202.min) == "number" then
                    v192 += 1
                    local stringFormat = string.format
                    local stacks = v202.stacks
                    local min = v202.min
                    local v208 = v202.max or v202.min
                    addOddsRow("row", "Stacks of shards", stringFormat("%d × %d–%d", stacks, min, v208), v192)
                end

                if type(v201.lockedChance) == "number" then
                    v192 += 1
                    v193 += 1
                    addOddsRow("row", "An item you don't own yet", (oddsValue({chance = v201.lockedChance}) or "0%"), v192)
                end

                v192 += 1
                addOddsRow("title", "Chance each item is in your drop", nil, v192)

                for _, item in v201.items do
                    if type(item) == "table" then
                        if type(item.item) ~= "string" then
                            continue
                        end

                        if type(item.chance) ~= "number" then
                            continue
                        end

                        v192 += 1
                        v193 += 1
                        local text = weaponInfo.Name(item.item)
                        local text2 = oddsValue({chance = item.chance}) or "0%"
                        local layoutOrder = v192
                        local v214 = item.locked and "LOCKED" or nil
                        addOddsRow("row", text, text2, layoutOrder, v214)
                    end
                end

                v192 += 1
                addOddsRow("note", "For your collection right now: maxed items never drop, and items in the loadout you carry turn up more often. Stack sizes are random within the range above.", nil, v192)
            end

            if v193 == 0 then
                v192 += 1
                addOddsRow("note", "The odds are on their way from the server. Try again in a moment.", nil, v192)
            end

            return v193
        end

        local function priceLabel(a216, a217: string)
            --[[
              name: priceLabel
              line: 756
              upvalues:
                economy (copy, index: 1)
                Unlocks (copy, index: 2)
            ]]
            if economy.Pending(a216) then
                return "…"
            end

            local v219 = if const v218 = if a216 == Unlocks.FIRST_DROP.key then economy.Price("drop_golden") else nil then string.format("<font color=\"#C9F5D6\"><s>%d</s></font> ", v218) else ""

            return string.format("%s  <font color=\"%s\">%s</font> %s%s", a217, "#FFFFFF", economy.ROBUX, v219, economy.PriceAmount(a216))
        end

        local function paintShop()
            --[[
              name: paintShop
              line: 766
              upvalues:
                economy (copy, index: 1)
                ui26 (copy, index: 2)
                a19 (copy, index: 3)
                v154 (copy, index: 4)
                ui27 (copy, index: 5)
                v150 (copy, index: 6)
                priceLabel (copy, index: 7)
                v151 (copy, index: 8)
                v162 (copy, index: 9)
                v163 (copy, index: 10)
                v152 (copy, index: 11)
            ]]
            local flooredValue
            local v222
            local flooredValue2
            local v224, v225, v226, v227 = false, false, false, false
            local v228 = economy.DropInfo("golden")
            local number = tonumber(v228.stacks) or 4
            local number2 = tonumber(v228.min)
            local number3 = tonumber(v228.max)

            if number2 then
                if number3 then
                    flooredValue2 = math.floor(((number * (number2 + number3)) / 2) + 0.5)
                else
                    v224 = true
                end
            else
                v224 = true
            end

            if v224 then
                flooredValue2 = 60
            end

            local v232 = economy.GoldenOffer()
            local v233 = economy.OfferLeft()

            if v232 then
                if v232.state ~= "active" then
                    v225 = true
                elseif v233 then
                    ui26.RichText = true
                    a19.Loc.Rich(ui26, string.format("<font color=\"#FF8C92\"><b>ONE-TIME OFFER</b>: ends in %s</font>\nAbout %d shards in %d big stacks.", economy.FormatLeft(v233), flooredValue2, number))
                else
                    v225 = true
                end
            else
                v225 = true
            end

            if v225 then
                a19.Loc.Rich(ui26, string.format("About %d shards in %d big stacks.\nOne is always an item you don't own yet.", flooredValue2, number))
            end

            if v232 then
                if v232.state ~= "active" then
                    v226 = true
                else
                    v222 = economy.OfferDiscount()
                end
            else
                v226 = true
            end

            if v226 then
                v222 = nil
            end

            v154.Visible = v222 ~= nil

            if v222 then
                v154:FindFirstChild("Text").Text = string.format("-%d%%", v222)
            end

            ui27.Text = string.format("About %d shards in %d stacks. Odds for your collection, before you buy.", flooredValue2, number)
            local v234 = economy.DropKey(1)
            local v235 = economy.DropKey(5)
            v150:SetText(priceLabel(v234, "1 DROP"))
            v151:SetText(priceLabel(v235, "5 DROPS"))
            v162:SetText(priceLabel(v234, "BUY 1"))
            v163:SetText(priceLabel(v235, "BUY 5"))
            v150:SetEnabled(not economy.Pending(v234))
            v151:SetEnabled(not economy.Pending(v235))
            v162:SetEnabled(not economy.Pending(v234))
            v163:SetEnabled(not economy.Pending(v235))
            local v236 = economy.Price(v234) or 0
            local v237 = economy.Price(v235) or 0

            if not (0 < v236) then
                v227 = true
            elseif not (0 < v237) then
                v227 = true
            else
                flooredValue = math.floor(((1 - (v237 / (5 * v236))) * 100) + 0.5)
            end

            if v227 then
                flooredValue = 0
            end

            v152.Visible = 5 <= flooredValue
            v152:FindFirstChild("Text").Text = string.format("SAVE %d%%", flooredValue)
        end

        local function openOdds()
            --[[
              name: openOdds
              line: 800
              upvalues:
                buildOdds (copy, index: 1)
                paintShop (copy, index: 2)
                ui (copy, index: 3)
                v53 (copy, index: 4)
                parent22 (copy, index: 5)
                udim2FromOffset (copy, index: 6)
                scaleObj3 (copy, index: 7)
                ancestor (copy, index: 8)
                theme (copy, index: 9)
                a19 (copy, index: 10)
                guiService (copy, index: 11)
                v162 (copy, index: 12)
            ]]
            buildOdds()
            paintShop()
            local _ = ui.CanvasSize()
            local v240 = math.min(460, (math.floor(v53.Holder.Size.Y.Offset - 40)))
            parent22.Size = udim2FromOffset(560, v240)
            scaleObj3.Scale = math.min(1, (v53.Holder.Size.X.Offset - 40) / 560)
            ancestor.Visible = true
            ancestor.BackgroundTransparency = 1
            ui.Tween(ancestor, theme.Tween.Smooth, {BackgroundTransparency = 0.35})
            ui.SlideIn(parent22, Vector2.new(0, 24), theme.Tween.Pop, UDim2.fromScale(0.5, 0.5))
            a19.Sounds.Play("Open")

            if ui.Gamepad then
                guiService.SelectedObject = v162.Instance
            end
        end

        do
            local function closeOdds()
                --[[
                  name: closeOdds
                  line: 817
                  upvalues:
                    ancestor (copy, index: 1)
                    guiService (copy, index: 2)
                    v149 (copy, index: 3)
                ]]
                if not ancestor.Visible then
                    return
                end

                ancestor.Visible = false
                local selectedObject = guiService.SelectedObject

                if selectedObject and selectedObject:IsDescendantOf(ancestor) then
                    guiService.SelectedObject = v149.Instance
                end
            end

            v149.Activated:Connect(openOdds)
            v159.Activated:Connect(closeOdds)
            ancestor.Activated:Connect(closeOdds)
        end

        do
            local function buyDrops(a244)
                --[[
                  name: buyDrops
                  line: 830
                  upvalues:
                    economy (copy, index: 1)
                    paintShop (copy, index: 2)
                ]]
                if not economy.DropsAllowed() then
                    return
                end

                economy.Buy(economy.DropKey(a244))
                paintShop()
            end
        end

        v150.Activated:Connect(
            function()
                --[[
                  line: 837
                  upvalues:
                    economy (copy, index: 1)
                    paintShop (copy, index: 2)
                ]]
                if not economy.DropsAllowed() then
                    return
                end

                economy.Buy(economy.DropKey(1))
                paintShop()
            end
        )

        v151.Activated:Connect(
            function()
                --[[
                  line: 840
                  upvalues:
                    economy (copy, index: 1)
                    paintShop (copy, index: 2)
                ]]
                if not economy.DropsAllowed() then
                    return
                end

                economy.Buy(economy.DropKey(5))
                paintShop()
            end
        )

        v162.Activated:Connect(
            function()
                --[[
                  line: 843
                  upvalues:
                    economy (copy, index: 1)
                    paintShop (copy, index: 2)
                ]]
                if not economy.DropsAllowed() then
                    return
                end

                economy.Buy(economy.DropKey(1))
                paintShop()
            end
        )

        v163.Activated:Connect(
            function()
                --[[
                  line: 846
                  upvalues:
                    economy (copy, index: 1)
                    paintShop (copy, index: 2)
                ]]
                if not economy.DropsAllowed() then
                    return
                end

                economy.Buy(economy.DropKey(5))
                paintShop()
            end
        )

        do
            local function cardH()
                --[[
                  name: cardH
                  line: 851
                  upvalues:
                    ui (copy, index: 1)
                ]]
                if ui.Compact then
                    return 184
                end

                return 212
            end
        end

        local targets = {}
        local v247 = {}
        local v248 = nil
        local v249 = nil
        local v250 = nil
        local v251 = nil
        local v252 = nil

        local function makeCard(a254)
            --[[
              name: makeCard
              line: 896
              upvalues:
                economy (copy, index: 1)
                ui (copy, index: 2)
                udim2FromOffset (copy, index: 3)
                parent17 (copy, index: 4)
                selectionImageObject (copy, index: 5)
                colors (copy, index: 6)
                theme (copy, index: 7)
                fonts (copy, index: 8)
                RankArt (copy, index: 9)
                success (copy, index: 10)
                a19 (copy, index: 11)
                v249 (ref,  index: 12)
                v251 (ref,  index: 13)
                v248 (ref,  index: 14)
                v252 (ref,  index: 15)
            ]]
            local h
            local id = a254.id
            local startValue = economy.CategoryColor(id)
            local newUi = ui.new
            local v259 = {Selectable = true, Name = a254.id}
            local v260 = ui.Compact and 184 or 212
            v259.Size = udim2FromOffset(170, v260)
            v259.Parent = parent17
            local ui2 = newUi("TextButton", v259)
            ui2.SelectionImageObject = selectionImageObject
            local ui3 = ui.new("Frame", {Name = "Inner", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.08, ClipsDescendants = true, (ui.Corner(14)), Parent = ui2})
            local grad = ui.Gradient(startValue:Lerp(colors.Panel, 0.82), colors.PanelHi:Lerp(colors.Panel, 0.6), 115)
            grad.Parent = ui3
            local scale = ui.GetScaleObj(ui3, "HoverScale")
            local stroke = ui.Stroke(colors.Stroke, 1, 0.9)
            stroke.Parent = ui3
            local glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.72, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 64), Size = udim2FromOffset(190, 150), ImageColor3 = startValue, Parent = ui3})
            local icon = ui.new("Frame", {Name = "Icon", ZIndex = 2, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 12), Size = UDim2.new(1, -28, 1, -100), Parent = ui3})
            local ui4 = ui.new("Frame", {Name = "Level", Position = udim2FromOffset(8, 8), AutomaticSize = Enum.AutomaticSize.X, Size = udim2FromOffset(0, 24), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.25, ZIndex = 4, ui.Corner(theme.Radius.Pill), (ui.Padding(0, 9, 0, 9)), Parent = ui3})
            local lvText = ui.new("TextLabel", {Name = "Text", Text = "LV 1", RichText = true, TextSize = 14, ZIndex = 4, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Display, Parent = ui4})
            local ui5 = ui.new("Frame", {Name = "Lock", Position = udim2FromOffset(8, 8), Size = udim2FromOffset(28, 28), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.25, ZIndex = 4, (ui.Corner(theme.Radius.Pill)), Parent = ui3})
            ui.Image(ui.Assets.Icons.Lock, {ZIndex = 4, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(15, 15), ImageColor3 = colors.TextDim, Parent = ui5})
            local name = ui.new("TextLabel", {Name = "ItemName", TextSize = 17, ZIndex = 3, Position = UDim2.new(0, 12, 1, -84), Size = UDim2.new(1, -24, 0, 22), Text = a254.name, FontFace = fonts.Bold, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3})
            local sub = ui.new("TextLabel", {Name = "Sub", Text = "", TextSize = 11, ZIndex = 3, Position = UDim2.new(0, 12, 1, -61), Size = UDim2.new(0.62, -12, 0, 15), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui3})
            local meta = ui.new("TextLabel", {Name = "Meta", Text = "", TextSize = 11, ZIndex = 3, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 1, -61), Size = UDim2.new(0.38, 0, 0, 15), FontFace = fonts.Heavy, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Right, Parent = ui3})
            local rankEmblem = RankArt.Emblem(1, 18, {Name = "RankEmblem", ZIndex = 3, Position = UDim2.new(0, 10, 1, -62.5), Parent = ui3})
            rankEmblem.Visible = false
            local ui6 = ui.new("Frame", {Name = "Shards", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -10), Size = UDim2.new(1, -20, 0, 22), BackgroundColor3 = colors.Inset, BackgroundTransparency = 0.1, ClipsDescendants = true, ZIndex = 3, (ui.Corner(theme.Radius.Pill)), Parent = ui3})
            local ui7 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 3, (ui.Corner(theme.Radius.Pill)), Parent = ui6})
            local barFillGrad = ui.Gradient(theme.Lighten(colors.Accent, 0.2), colors.Accent, 90)
            barFillGrad.Parent = ui7
            local ui8 = ui.new("TextLabel", {Name = "Count", Text = "", TextSize = 14, ZIndex = 4, Size = UDim2.fromScale(1, 1), FontFace = fonts.Display, Parent = ui6})
            ui.TextStroke(colors.Void, 1.2, 0.35).Parent = ui8
            local ui9 = ui.new("TextButton", {Name = "Upgrade", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -8), Size = UDim2.new(1, -16, 0, 30), BackgroundColor3 = Color3.new(1, 1, 1), Text = "", Selectable = true, Visible = false, ZIndex = 6, ui.Corner(theme.Radius.Pill), ui.Gradient(Color3.fromRGB(84, 224, 124), Color3.fromRGB(40, 184, 92), 90), (ui.Stroke(Color3.fromRGB(170, 255, 200), 1, 0.5)), Parent = ui3})
            ui9.SelectionImageObject = selectionImageObject
            local upScale = ui.GetScaleObj(ui9, "Pulse")
            local upGlow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.6, ZIndex = 5, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, 30, 2.6, 0), ImageColor3 = success, Parent = ui9})
            local parent = ui.new("Frame", {Size = UDim2.fromScale(1, 1), ZIndex = 6, (ui.List(Enum.FillDirection.Horizontal, 5, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = ui9})
            ui.Icon("chevUp", 13, colors.Text, {LayoutOrder = 1, ZIndex = 6, Parent = parent})
            ui.new("TextLabel", {Text = "UPGRADE", TextSize = 15, LayoutOrder = 2, ZIndex = 6, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromScale(0, 1), FontFace = fonts.Display, Parent = parent})
            local flash = ui.new("Frame", {Name = "Flash", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Accent, BackgroundTransparency = 1, ZIndex = 5, (ui.Corner(14)), Parent = ui3})
            local v284 = {state = "locked", section = "locked", rendered = false, visible = true, shown = false, hover = false, y = 0, id = a254.id, holder = ui2, scale = scale, inner = ui3, grad = grad, stroke = stroke, glow = glow, icon = icon, lv = ui4, lvText = lvText, lock = ui5, name = name, sub = sub, meta = meta, rankEmblem = rankEmblem, barBg = ui6, barFill = ui7, barFillGrad = barFillGrad, barText = ui8, up = ui9, upScale = upScale, upGlow = upGlow, flash = flash}

            if ui.Compact then
                h = 184
            else
                h = 212
            end

            v284.h = h

            ui2.MouseEnter:Connect(
                function()
                    --[[
                      line: 1060
                      upvalues:
                        ui (copy, index: 1)
                        v284 (copy, index: 2)
                        a19 (copy, index: 3)
                        scale (copy, index: 4)
                        theme (copy, index: 5)
                        v249 (ref,  index: 6)
                    ]]
                    if ui.Touch then
                        return
                    end

                    v284.hover = true
                    a19.Sounds.Play("Hover")
                    ui.Tween(scale, theme.Tween.PopSmall, {Scale = 1.03})
                    v249(v284)
                end
            )

            ui2.MouseLeave:Connect(
                function()
                    --[[
                      line: 1069
                      upvalues:
                        v284 (copy, index: 1)
                        ui (copy, index: 2)
                        scale (copy, index: 3)
                        theme (copy, index: 4)
                        v249 (ref,  index: 5)
                    ]]
                    v284.hover = false
                    ui.Tween(scale, theme.Tween.Fast, {Scale = 1})
                    v249(v284)
                end
            )

            ui2.MouseButton1Down:Connect(
                function()
                    --[[
                      line: 1074
                      upvalues:
                        ui (copy, index: 1)
                        scale (copy, index: 2)
                        theme (copy, index: 3)
                    ]]
                    ui.Tween(scale, theme.Tween.Instant, {Scale = 0.97})
                end
            )

            ui2.MouseButton1Up:Connect(
                function()
                    --[[
                      line: 1077
                      upvalues:
                        ui (copy, index: 1)
                        scale (copy, index: 2)
                        theme (copy, index: 3)
                        v284 (copy, index: 4)
                    ]]
                    local scale2
                    local tween = ui.Tween
                    local popSmall = theme.Tween.PopSmall
                    local v288 = {}

                    if v284.hover then
                        scale2 = 1.03
                    else
                        scale2 = 1
                    end

                    v288.Scale = scale2
                    tween(scale, popSmall, v288)
                end
            )

            ui2.Activated:Connect(
                function()
                    --[[
                      line: 1080
                      upvalues:
                        a19 (copy, index: 1)
                        v251 (ref,  index: 2)
                        a254 (copy, index: 3)
                    ]]
                    a19.Sounds.Play("Select")
                    v251(a254.id)
                end
            )

            ui2.SelectionGained:Connect(
                function()
                    --[[
                      line: 1084
                      upvalues:
                        v248 (ref,  index: 1)
                        a254 (copy, index: 2)
                        v251 (ref,  index: 3)
                    ]]
                    if v248 ~= a254.id then
                        v251(a254.id, {quiet = true})
                    end
                end
            )

            ui.TrackPress(ui9)

            ui9.MouseEnter:Connect(
                function()
                    --[[
                      line: 1090
                      upvalues:
                        ui (copy, index: 1)
                        a19 (copy, index: 2)
                    ]]
                    if not ui.Touch then
                        a19.Sounds.Play("Hover")
                    end
                end
            )

            ui9.Activated:Connect(
                function(a289)
                    --[[
                      line: 1095
                      upvalues:
                        v251 (ref,  index: 1)
                        a254 (copy, index: 2)
                        v252 (ref,  index: 3)
                        ui9 (copy, index: 4)
                    ]]
                    v251(a254.id, {quiet = true})
                    v252(a254.id, a289, ui9)
                end
            )

            return v284
        end

        v249 = function(a290)
            --[[
              line: 1102
              upvalues:
                stateOf (copy, index: 1)
                economy (copy, index: 2)
                v248 (ref,  index: 3)
                gold (copy, index: 4)
                colors (copy, index: 5)
                a19 (copy, index: 6)
                weaponIcon (copy, index: 7)
                success (copy, index: 8)
                theme (copy, index: 9)
                RankArt (copy, index: 10)
                weaponInfo (copy, index: 11)
            ]]
            local color
            local id = a290.id
            local state = stateOf(id)
            a290.state = state
            local v294 = economy.Level(id)
            local v295, v296 = economy.Progress(id)
            local startValue = economy.CategoryColor(id)
            local v298 = v248 == id
            local visible = state == "locked"
            a290.lock.Visible = visible
            a290.lv.Visible = not visible

            if state ~= "max" then
                a290.lv.BackgroundColor3 = colors.Void
                a290.lv.BackgroundTransparency = 0.25
                local rich = a19.Loc.Rich
                local lvText = a290.lvText
                local stringFormat = string.format
                local textDim = colors.TextDim
                rich(lvText, stringFormat("<font size=\"11\" color=\"%s\">LV</font> %d", string.format("#%02X%02X%02X", math.floor((textDim.R * 255) + 0.5), math.floor((textDim.G * 255) + 0.5), (math.floor((textDim.B * 255) + 0.5))), v294))
                a290.lvText.TextColor3 = colors.Text
            else
                a290.lv.BackgroundColor3 = gold
                a290.lv.BackgroundTransparency = 0
                a290.lvText.Text = "MAX"
                a290.lvText.TextColor3 = colors.TextDark
            end

            local grad = a290.grad

            if visible then
                color = ColorSequence.new(colors.Panel, colors.Panel)
            else
                local v305 = state ~= "max" and (a290.hover and 0.24 or 0.18) or 0.22
                color = ColorSequence.new(startValue:Lerp(colors.Panel, 1 - v305), colors.PanelHi:Lerp(colors.Panel, 0.6))
            end

            grad.Color = color
            a290.inner.BackgroundTransparency = visible and 0.3 or 0.08
            a290.glow.ImageTransparency = visible and 1 or a290.hover and 0.62 or v298 and 0.62 or 0.74

            if a290.rendered then
                weaponIcon.SetDim(a290.icon, visible)
            end

            a290.name.TextColor3 = if visible then colors.TextDim else colors.Text

            if v298 then
                a290.stroke.Color = if state == "ready" then success else colors.Accent
                a290.stroke.Thickness = 2
                a290.stroke.Transparency = 0
            elseif state == "ready" then
                a290.stroke.Color = success
                a290.stroke.Thickness = 2
            elseif state == "max" then
                a290.stroke.Color = gold
                a290.stroke.Thickness = 1
                a290.stroke.Transparency = 0.55
            else
                a290.stroke.Color = colors.Stroke
                a290.stroke.Thickness = 1
                a290.stroke.Transparency = a290.hover and 0.6 or 0.9
            end

            a290.up.Visible = state == "ready"
            a290.barBg.Visible = state ~= "ready"
            local v306 = not (0 < v296) and 1 or math.clamp(v295 / v296, 0, 1)
            local barFill = a290.barFill
            local v308 = UDim2.fromScale
            local v309 = state == "max" and 1 or v306
            barFill.Size = v308(v309, 1)
            a290.barFill.Visible = (state == "max") or (0 < v295)
            a290.rankEmblem.Visible = false
            a290.sub.Position = UDim2.new(0, 12, 1, -61)
            a290.sub.Size = UDim2.new(0.62, -12, 0, 15)

            if state == "max" then
                a290.barFillGrad.Color = ColorSequence.new(theme.Lighten(gold, 0.15), gold:Lerp(Color3.fromRGB(180, 110, 10), 0.3))
                a290.barText.Text = "MAX"
                a290.sub.Text = "MAX LEVEL"
                a290.sub.TextColor3 = gold
                a290.meta.Text = string.upper(economy.BonusText(id, v294))
                a290.meta.TextColor3 = gold

                return
            end

            if visible and not economy.RankAllows(id) then
                local v310 = economy.ItemRank(id)
                a290.barFillGrad.Color = ColorSequence.new(theme.Lighten(colors.Accent, 0.1), colors.AccentDark)
                a290.barText.Text = string.format("%d / %d", v295, v296)
                RankArt.SetEmblem(a290.rankEmblem, v310)
                a290.rankEmblem.Visible = true
                a290.sub.Position = UDim2.new(0, 32, 1, -61)
                a290.sub.Size = UDim2.new(1, -44, 0, 15)
                a290.sub.Text = "REACH " .. string.upper(RankArt.Ranks.Get(v310).name)
                a290.sub.TextColor3 = RankArt.Color(v310)
                a290.meta.Text = ""

                return
            end

            if visible then
                a290.barFillGrad.Color = ColorSequence.new(theme.Lighten(colors.Accent, 0.1), colors.AccentDark)
                a290.barText.Text = string.format("%d / %d", v295, v296)
                a290.sub.Text = "LOCKED"
                a290.sub.TextColor3 = colors.TextMuted
                a290.meta.Text = "TO UNLOCK"
                a290.meta.TextColor3 = colors.TextMuted

                return
            end

            if state == "ready" then
                a290.sub.Text = "UPGRADE READY"
                a290.sub.TextColor3 = theme.Lighten(success, 0.15)
                a290.meta.Text = string.format("%d / %d", v295, v296)
                a290.meta.TextColor3 = colors.TextDim

                return
            end

            if state == "fixed" then
                local v311
                a290.barFill.Visible = false
                a290.barText.Text = "NO LEVELS"
                local sub = a290.sub
                local v313 = weaponInfo.Get(id)
                v308 = string.upper

                if v313 then
                    v311 = weaponInfo.CATEGORY_SINGULAR[v313.category] or ""
                else
                    v311 = ""
                end

                sub.Text = v308(v311)
                a290.sub.TextColor3 = colors.TextMuted
                a290.meta.Text = ""

                return
            end

            local text2
            a290.barFillGrad.Color = ColorSequence.new(theme.Lighten(colors.Accent, 0.2), colors.Accent)
            a290.barText.Text = string.format("%d / %d", v295, v296)
            local sub = a290.sub

            if not (1 < v294) then
                local text
                local v317 = weaponInfo.Get(id)
                local stringUpper = string.upper

                if v317 then
                    text = weaponInfo.CATEGORY_SINGULAR[v317.category] or ""
                else
                    text = ""
                end

                text2 = stringUpper(text)
            else
                text2 = string.upper(economy.BonusText(id, v294))
            end

            sub.Text = text2
            a290.sub.TextColor3 = colors.TextMuted
            a290.meta.Text = "TO LV " .. v294 + 1
            a290.meta.TextColor3 = colors.TextMuted
        end

        local v319 = {}

        local function queueVisible()
            --[[
              name: queueVisible
              line: 1205
              upvalues:
                parent17 (copy, index: 1)
                v131 (ref,  index: 2)
                targets (copy, index: 3)
                v319 (copy, index: 4)
                weaponIcon (copy, index: 5)
            ]]
            local v321 = math.max(parent17.AbsoluteSize.X / math.max(v131, 1), 0.01)
            local v322 = parent17.CanvasPosition.Y / v321
            local v323 = v322 + parent17.AbsoluteWindowSize.Y / v321

            for _, target in targets do
                local v326
                local visible = target.visible

                if visible then
                    v326 = false
                    local v328 = target.y + target.h

                    if v322 - target.h <= v328 then
                        v326 = target.y <= v323 + target.h
                    end
                else
                    v326 = visible
                end

                local v329, v330 = false, false

                if v326 then
                    if target.rendered then
                        v329 = true
                    else
                        target.rendered = true
                        table.insert(v319, target)
                    end
                else
                    v329 = true
                end

                if v329 and target.rendered then
                    if target.visible then
                        if target.y + target.h < v322 - (target.h * 2) then
                            v330 = true
                        else
                            local y = target.y

                            if v323 + (target.h * 2) < y then
                                v330 = true
                            end
                        end
                    else
                        v330 = true
                    end
                end

                if v330 then
                    target.rendered = false

                    if const index = table.find(v319, target) then
                        table.remove(v319, index)
                    end

                    weaponIcon.Set(target.icon, nil)
                end
            end
        end

        runService.Heartbeat:Connect(
            function()
                --[[
                  line: 1225
                  upvalues:
                    v319 (copy, index: 1)
                    v53 (copy, index: 2)
                    ui (copy, index: 3)
                    weaponIcon (copy, index: 4)
                    skins (copy, index: 5)
                ]]
                if #v319 == 0 or not v53.IsOpen then
                    return
                end

                local v333 = ui.Touch and 2 or 4

                for _ = 1, v333 do
                    local removedValue = table.remove(v319, 1)
                    if not removedValue then
                        break
                    end

                    weaponIcon.Set(removedValue.icon, removedValue.id, {outline = false, glow = false, skin = skins.Equipped(removedValue.id)})
                    weaponIcon.SetDim(removedValue.icon, removedValue.state == "locked")
                end
            end
        )

        parent17:GetPropertyChangedSignal("CanvasPosition"):Connect(queueVisible)
        local visible = true
        local visible2 = false
        local v338 = nil

        do
            local function skinsH(a340)
                --[[
                  name: skinsH
                  line: 1244
                ]]
                if a340 then
                    return 72
                end

                return 96
            end
        end

        local function layoutPanel(a342, a343, a344)
            --[[
              name: layoutPanel
              line: 1247
              upvalues:
                v338 (ref,  index: 1)
                parent (copy, index: 2)
                udim2FromOffset (copy, index: 3)
                parent2 (copy, index: 4)
                ui8 (copy, index: 5)
                parent7 (copy, index: 6)
                ui9 (copy, index: 7)
                visible2 (ref,  index: 8)
                ui (copy, index: 9)
                parent4 (copy, index: 10)
                parent6 (copy, index: 11)
                v67 (copy, index: 12)
                ui10 (copy, index: 13)
                ui11 (copy, index: 14)
                v80 (copy, index: 15)
                parent8 (copy, index: 16)
                ui12 (copy, index: 17)
                ui13 (copy, index: 18)
                v94 (copy, index: 19)
                maxLevel (copy, index: 20)
                parent10 (copy, index: 21)
                parent9 (copy, index: 22)
                ui14 (copy, index: 23)
                ui15 (copy, index: 24)
                ui16 (copy, index: 25)
                ui17 (copy, index: 26)
                parent12 (copy, index: 27)
                v129 (ref,  index: 28)
                ui19 (copy, index: 29)
                parent13 (copy, index: 30)
                v126 (copy, index: 31)
                ui20 (copy, index: 32)
                parent14 (copy, index: 33)
                ui21 (copy, index: 34)
                visible (ref,  index: 35)
                parent11 (copy, index: 36)
                v100 (copy, index: 37)
                ui18 (copy, index: 38)
            ]]
            local v345
            local v346
            local v347 = {}
            local v348 = a344 and 1 or 0
            v347[1], v347[2], v347[3] = a342, a343, v348
            v338 = v347
            parent.Size = udim2FromOffset(a342, a343)
            local v349 = a344 and 12 or 16
            local v350 = a342 - v349 * 2
            local v351 = a344 and 48 or 56
            local v352 = a344 and 14 or 16

            if a344 then
                parent2.Position = udim2FromOffset(v349, v349)
                parent2.Size = udim2FromOffset(104, 104)
                local v353 = v349 + 104 + 12
                ui8.MaxTextSize = 24
                parent7.Position = udim2FromOffset(v353, v349 + 20)
                parent7.Size = udim2FromOffset((a342 - v353) - v349, 30)
                ui9.Position = udim2FromOffset(v353, v349 + 54)
                ui9.Size = udim2FromOffset((a342 - v353) - v349, 16)
                ui9.TextSize = 12
                v345 = v349 + 104 + 12
            else
                local v354 = visible2 and 56 or 0
                local v355 = v354 + 279
                local v356 = ((v351 + 16) + 4) + v352 + v349
                local clampedValue = math.clamp(((a343 - v349) - v355) - v356, 150, 300)
                parent2.Position = udim2FromOffset(v349, v349)
                parent2.Size = udim2FromOffset(v350, clampedValue)
                ui8.MaxTextSize = 30
                local v358 = v349 + clampedValue + 14
                parent7.Position = udim2FromOffset(v349, v358)
                parent7.Size = udim2FromOffset(v350, 36)
                local v359 = v358 + 36
                ui9.Position = udim2FromOffset(v349, v359)
                ui9.Size = udim2FromOffset(v350, 20)
                ui9.TextSize = 15
                v345 = v359 + 38
            end

            local scale = a344 and 0.8 or 1
            ui.GetScaleObj(parent4, "Size").Scale = scale
            ui.GetScaleObj(parent6, "Size").Scale = scale
            v67.TextSize = a344 and 30 or 52
            ui10.Position = udim2FromOffset(v349, v345)
            ui10.Size = udim2FromOffset(v350, 16)
            ui10.TextSize = a344 and 11 or 12
            ui11.Position = udim2FromOffset(v349, v345)
            ui11.Size = udim2FromOffset(v350, 16)
            ui11.TextSize = a344 and 11 or 12
            local v361 = v345 + 18
            local v362 = a344 and 20 or 26
            v80.Frame.Position = udim2FromOffset(v349, v361)
            v80.Frame.Size = udim2FromOffset(v350, v362)
            parent8.TextSize = a344 and 14 or 17
            local v363 = a344 and 12 or 16
            v361 += v362 + v363
            ui12.Position = udim2FromOffset(v349, v361)
            ui12.Size = udim2FromOffset(v350, 1)
            local v364 = a344 and 10 or 16
            v361 += v364 + 1
            ui13.Position = udim2FromOffset(v349, v361)
            ui13.Size = udim2FromOffset(v350, 16)
            ui13.TextSize = a344 and 11 or 12
            local v365 = a344 and 18 or 26

            for _, v367 in v94 do
                local v368 = a344 and 6 or 8
                v367.Size = udim2FromOffset(v365, v368)
            end

            local v369 = maxLevel * v365 + (maxLevel - 1) * 6
            parent10.Position = udim2FromOffset((v349 + v350) - v369, v361 + 4)
            parent10.Size = udim2FromOffset(v369, 8)
            local v370 = a344 and 2 or 4
            v361 += v370 + 16
            parent9.Position = udim2FromOffset(v349, v361)
            local v371 = a344 and 30 or 40
            parent9.Size = udim2FromOffset(v350, v371)
            ui14.TextSize = a344 and 24 or 34
            ui15.TextSize = a344 and 24 or 34
            ui16.TextSize = a344 and 14 or 17
            local v372 = a344 and 30 or 40
            local v373 = a344 and 4 or 8
            local v374 = v361 + (v372 + v373)
            ui17.Position = udim2FromOffset(v349, v374)
            local v375 = a344 and 34 or 40
            ui17.Size = udim2FromOffset(v350, v375)
            ui17.TextSize = a344 and 13 or 14
            ui17.Visible = not visible2
            local v376 = a344 and 34 or 40
            parent12.Visible = visible2

            if visible2 then
                local v377 = a344 and 72 or 96
                v129 = a344 and 44 or 64
                parent12.Position = udim2FromOffset(v349, v374)
                parent12.Size = udim2FromOffset(v350, v377)
                ui19.TextSize = a344 and 11 or 12
                parent13.Position = udim2FromOffset(0, 20)
                parent13.Size = UDim2.new(1, 0, 0, v129)
                local uiListLayout = parent13:FindFirstChildOfClass("UIListLayout")
                local newUDim = UDim.new
                local v380 = a344 and 6 or 8
                uiListLayout.Padding = newUDim(0, v380)

                for _, v382 in v126 do
                    v382.button.Size = udim2FromOffset(v129, v129)
                end

                local v383 = v129 + 20
                local v384 = a344 and 4 or 6
                local v385 = v383 + v384
                ui20.Position = udim2FromOffset(0, v385)
                local newUDim2 = UDim2.new
                local v387 = a344 and 16 or 18
                ui20.Size = newUDim2(1, 0, 0, v387)
                ui20.TextSize = a344 and 12 or 13
                parent14.Position = UDim2.new(1, 0, 0, v385)
                local v388 = a344 and 16 or 18
                parent14.Size = udim2FromOffset(0, v388)
                ui21.TextSize = a344 and 12 or 13
                v346 = v377
            else
                v346 = v376
            end

            local v389 = ((a343 - (v374 + v346)) - v349) - v351 - 8
            visible = (v352 + 4) <= v389
            local v390 = if visible then ((a343 - v349) - v352) - 4 - v351 else a343 - v349 - v351
            parent11.Position = udim2FromOffset(v349, v390)
            parent11.Size = udim2FromOffset(v350, v351)
            v100.Label.TextSize = a344 and 18 or 21
            ui18.Position = udim2FromOffset(v349, (v390 + v351) + 4)
            ui18.Size = udim2FromOffset(v350, v352)
            ui18.TextSize = a344 and 12 or 13
        end

        local v391 = nil
        local count = 0
        local v393 = nil
        local v394 = nil
        local v395 = nil

        local v396 = function()
            --[[
              line: 1368
              upvalues:
                v248 (ref,  index: 1)
                skins (copy, index: 2)
                visible2 (ref,  index: 3)
                v338 (ref,  index: 4)
                layoutPanel (copy, index: 5)
                stateOf (copy, index: 6)
                economy (copy, index: 7)
                v391 (ref,  index: 8)
                v393 (ref,  index: 9)
                ui3 (copy, index: 10)
                weaponIcon (copy, index: 11)
                ui (copy, index: 12)
                theme (copy, index: 13)
                parent7 (copy, index: 14)
                weaponInfo (copy, index: 15)
                a19 (copy, index: 16)
                ui9 (copy, index: 17)
                formattedText (copy, index: 18)
                v34 (copy, index: 19)
                colors (copy, index: 20)
                maxLevel (copy, index: 21)
                success (copy, index: 22)
                gold (copy, index: 23)
                v61 (copy, index: 24)
                v62 (copy, index: 25)
                uiGradient (copy, index: 26)
                uiStroke (copy, index: 27)
                parent6 (copy, index: 28)
                parent4 (copy, index: 29)
                ui5 (copy, index: 30)
                udim2FromOffset (copy, index: 31)
                parent5 (copy, index: 32)
                ui6 (copy, index: 33)
                ui7 (copy, index: 34)
                v69 (copy, index: 35)
                v80 (copy, index: 36)
                parent8 (copy, index: 37)
                ui11 (copy, index: 38)
                ui13 (copy, index: 39)
                ui16 (copy, index: 40)
                parent9 (copy, index: 41)
                parent10 (copy, index: 42)
                v89 (copy, index: 43)
                v91 (copy, index: 44)
                ui14 (copy, index: 45)
                v86 (copy, index: 46)
                ui15 (copy, index: 47)
                v94 (copy, index: 48)
                ui17 (copy, index: 49)
                RankArt (copy, index: 50)
                v99 (copy, index: 51)
                v100 (copy, index: 52)
                ui18 (copy, index: 53)
                v394 (ref,  index: 54)
                formattedText2 (copy, index: 55)
                visible (ref,  index: 56)
                v395 (ref,  index: 57)
            ]]
            local text
            local v398
            local v399
            local v400
            local v401 = v248
            if not v401 then
                return
            end

            local v402 = 0 < #skins.Listed(v401)

            if v402 ~= visible2 then
                visible2 = v402

                if v338 then
                    layoutPanel(v338[1], v338[2], v338[3] == 1)
                end
            end

            local v403 = stateOf(v401)
            local v404 = economy.Level(v401)
            local v405, v406 = economy.Progress(v401)
            local startValue = economy.CategoryColor(v401)
            local visible3 = v403 == "locked"
            local v409 = v391 ~= nil and v391.id == v401
            local skin = skins.Equipped(v401)

            if v393 ~= v401 or ui3:GetAttribute("Skin") ~= skin then
                v393 = v401
                ui3:SetAttribute("Skin", skin)
                weaponIcon.Set(ui3, v401, {spin = true, outline = true, glow = false, outlineScale = 1.035, outlineTransparency = 0.5, skin = skin, outlineColor = startValue:Lerp(Color3.new(1, 1, 1), 0.55)})
                ui.Pop(ui3, 0.85, theme.Tween.PopSmall)
            end

            weaponIcon.SetDim(ui3, visible3)
            parent7.Text = string.upper(weaponInfo.Name(v401))
            local v411 = weaponInfo.Get(v401)
            local stringUpper = string.upper

            if v411 then
                text = weaponInfo.CATEGORY_SINGULAR[v411.category] or ""
            else
                text = ""
            end

            local uppercaseText = stringUpper(text)

            if visible3 then
                a19.Loc.Rich(ui9, string.format("%s  <font color=\"%s\">·  LOCKED</font>", uppercaseText, formattedText))
            elseif v403 == "max" then
                a19.Loc.Rich(ui9, string.format("%s  <font color=\"%s\">·  MAX LEVEL</font>", uppercaseText, v34))
            elseif v403 == "fixed" then
                a19.Loc.Rich(ui9, string.format("%s  <font color=\"%s\">·  NO LEVELS</font>", uppercaseText, formattedText))
            else
                local rich = a19.Loc.Rich
                local stringFormat = string.format
                local textDim = colors.TextDim
                rich(ui9, stringFormat("%s  <font color=\"%s\">·  LEVEL %d OF %d</font>", uppercaseText, string.format("#%02X%02X%02X", math.floor((textDim.R * 255) + 0.5), math.floor((textDim.G * 255) + 0.5), (math.floor((textDim.B * 255) + 0.5))), v404, maxLevel))
            end

            local v417 = v403 == "fixed"

            if visible3 then
                v398 = colors.TextMuted
            elseif v403 ~= "ready" then
                v398 = if v403 == "max" then gold else startValue
            else
                v398 = success
            end

            local v418 = visible3 and 0.18 or 0.35
            v61.Color = ColorSequence.new(v398:Lerp(colors.Panel, 1 - v418), colors.PanelHi:Lerp(colors.Panel, 0.6))
            v62.ImageColor3 = v398
            v62.ImageTransparency = visible3 and 0.8 or 0.5
            uiGradient.Color = ColorSequence.new(v398:Lerp(colors.Panel, 0.9), colors.PanelLo)

            if v403 ~= "ready" then
                v399 = if v403 == "max" then gold else colors.Stroke
            else
                v399 = success
            end

            uiStroke.Color = v399
            uiStroke.Transparency = v403 ~= "ready" and v403 ~= "max" and 0.88 or 0.55
            parent6.Visible = visible3
            parent4.Visible = not visible3

            if not v409 then
                if v403 ~= "max" then
                    local v419
                    parent4.BackgroundColor3 = colors.Void
                    parent4.BackgroundTransparency = 0.2
                    ui5.Text = "LV"
                    ui5.TextSize = 14
                    ui5.TextColor3 = colors.TextDim
                    ui5.Size = udim2FromOffset(22, 34)
                    parent5.Visible = true
                    ui6.Text = tostring(v404)
                    ui6.Position = UDim2.new()
                    ui6.TextColor3 = colors.Text
                    ui7.Text = ""

                    if not (10 <= v404) then
                        v419 = 70
                    else
                        v419 = 90
                    end

                    parent4.Size = udim2FromOffset(v419, 34)
                else
                    parent4.BackgroundColor3 = gold
                    parent4.BackgroundTransparency = 0
                    ui5.Text = "MAX"
                    ui5.TextSize = 18
                    ui5.TextColor3 = colors.TextDark
                    ui5.Size = udim2FromOffset(52, 34)
                    parent5.Visible = false
                    parent4.Size = udim2FromOffset(76, 34)
                end

                v69.Color = if v403 == "ready" then success else colors.Stroke
                v69.Transparency = v403 ~= "ready" and 0.8 or 0.2
            end

            local v420 = not (0 < v406) and 1 or math.clamp(v405 / v406, 0, 1)

            if v403 ~= "max" then
                if v417 then
                    v80.Set(0, true)
                    parent8.Text = "NO LEVELS"
                    ui11.Text = ""
                else
                    if not v409 then
                        local v421
                        v80.Set(v420)
                        local setColor = v80.SetColor

                        if v403 ~= "ready" then
                            v421 = if visible3 then colors.AccentDark else colors.Accent
                        else
                            v421 = success
                        end

                        setColor(v421)
                        parent8.Text = string.format("%d / %d", v405, v406)
                    end

                    ui11.Text = visible3 and "TO UNLOCK" or "TO LEVEL " .. v404 + 1
                    ui11.TextColor3 = if v403 == "ready" then theme.Lighten(success, 0.15) else colors.TextDim
                end
            else
                v80.Set(1, true)
                v80.SetColor(gold)
                parent8.Text = "MAX"
                ui11.Text = "MAX LEVEL"
                ui11.TextColor3 = gold
            end

            local text2 = economy.StatWord(v401) or "damage"
            ui13.Text = v417 and "NO LEVEL BONUS" or string.upper(text2) .. " BONUS"
            local loc = a19.Loc
            local text6 = loc.Pick(text2 .. " (bonus)", text2)
            ui16.Text = text6
            parent9.Visible = not v417
            parent10.Visible = not v417
            local v426 = visible3 and 0 or economy.BonusPercent(v404)
            local v427 = economy.BonusPercent((math.min(maxLevel, math.max(v404, 1) + 1)))

            if not v409 then
                v89(v426, true)
                v91(v427, true)
            end

            if visible3 then
                v400 = colors.TextMuted
            else
                v400 = if v403 == "max" then gold else colors.Text
            end

            ui14.TextColor3 = v400
            v86.Visible = (v403 ~= "max") and not visible3
            ui15.Visible = (v403 ~= "max") and not visible3

            if not v409 then
                for v428, v429 in v94 do
                    local v430
                    local backgroundTransparency
                    local v432 = v428 <= v404

                    if v432 then
                        v430 = if v403 == "max" then gold else colors.Accent
                    else
                        v430 = if v428 == v404 + 1 and v403 == "ready" then success else colors.Inset
                    end

                    v429.BackgroundColor3 = v430

                    if v432 or v428 == v404 + 1 and v403 == "ready" then
                        backgroundTransparency = 0
                    else
                        backgroundTransparency = 0.1
                    end

                    v429.BackgroundTransparency = backgroundTransparency
                end
            end

            local flooredValue = math.floor((economy.BONUS_PER_LEVEL * 100) + 0.5)

            if v417 then
                ui17.Text = loc.T("Nothing on this item scales with levels: it's the same for everyone, and it never drops once you own it.")
            elseif visible3 and not economy.RankAllows(v401) then
                local v434 = RankArt.Ranks.Get(economy.ItemRank(v401))
                ui17.Text = loc.T(string.format("Joins your drops at %s (%s trophies). Win matches to climb the Rank Road.", v434.name, ui.FormatNumber(v434.trophies)))
            elseif visible3 and economy.MaxLevel(v401) <= 1 then
                ui17.Text = loc.T("Nothing on this item scales with levels: unlock it once and it's yours.")
            elseif visible3 then
                ui17.Text = loc.T(string.format("Unlocks at level 1. Each level after that adds +%d%% %s, up to +%d%%.", flooredValue, text6, economy.MaxBonusPercent()))
            elseif v403 ~= "max" then
                if not (v404 <= 1) then
                    ui17.Text = loc.T(string.format("Level %d adds another +%d%% %s (max +%d%%).", v404 + 1, flooredValue, text6, economy.MaxBonusPercent()))
                else
                    ui17.Text = loc.T(string.format("Level %d adds +%d%% %s.", v404 + 1, flooredValue, text6))
                end
            else
                ui17.Text = loc.T(string.format("Maxed out: +%d%% %s for good. The cap may rise in a later update.", v426, text6))
            end

            local v435 = math.max(0, v406 - v405)
            v99.ImageTransparency = 1

            if visible3 and not economy.RankAllows(v401) then
                local v436 = economy.ItemRank(v401)
                v100:SetStyle("Dark")
                v100:SetEnabled(true)
                v100:SetText("UNLOCKS AT " .. string.upper(RankArt.Ranks.Get(v436).name))
                ui18.Text = loc.T("See the Rank Road")
            elseif visible3 then
                local v437 = economy.ItemKey(v401)
                local canBuy = economy.CanBuy(v437)
                local v439 = economy.Pending(v437)

                if canBuy then
                    v100:SetStyle("Primary")
                    v100:SetEnabled(not v439)
                    local text3 = v439 and "UNLOCKING…"
                        or string.format("UNLOCK NOW   <font color=\"%s\">%s</font> %s", "#FFFFFF", economy.ROBUX, economy.PriceAmount(v437))
                    v100:SetText(text3)
                    local t = loc.T
                    local stringFormat = string.format
                    local v443 = v435 ~= 1 and "s" or ""
                    ui18.Text = t(stringFormat("or find %d more shard%s in drops", v435, v443))
                else
                    v100:SetStyle("Dark")
                    v100:SetEnabled(false)
                    local stringFormat = string.format
                    local v445 = v435 ~= 1 and "S" or ""
                    v100:SetText(stringFormat("FIND %d MORE SHARD%s", v435, v445))
                    ui18.Text = loc.T("Win matches to find shards")
                end
            elseif v403 == "max" or v417 then
                v100:SetStyle("Dark")
                v100:SetEnabled(false)
                local text4 = v417 and "NO UPGRADES" or "MAX LEVEL"
                v100:SetText(text4)
                ui18.Text = loc.T("It won't drop any more: shards go to your other items")
            elseif v403 == "ready" then
                local v447 = v394 == v401 or economy.Upgrading(v401)
                v100:SetStyle("Success")
                v100:SetEnabled(not v447)
                local text5 = v447 and "UPGRADING…" or string.format("UPGRADE TO LV %d", v404 + 1)
                v100:SetText(text5)
                ui18.Text = loc.T(string.format("Spends %d shards  ·  <font color=\"%s\">%s</font>", v406, formattedText2, loc.T(economy.BonusText(v401, v404 + 1))))
            else
                v100:SetStyle("Dark")
                v100:SetEnabled(false)
                local stringFormat = string.format
                local v450 = v435 ~= 1 and "S" or ""
                v100:SetText(stringFormat("NEED %d MORE SHARD%s", v435, v450))
                ui18.Text = loc.T("Win matches to find shards")
            end

            ui18.Visible = visible

            if v409 then
                v100:SetEnabled(false)
            end

            if visible2 then
                v395(v401)
            end
        end

        do
            local v451 = hex(theme.Lighten(colors.Success, 0.15))

            local function makeChip(id, a454, layoutOrder)
                --[[
                  name: makeChip
                  line: 1562
                  upvalues:
                    data (copy, index: 1)
                    colors (copy, index: 2)
                    ui (copy, index: 3)
                    udim2FromOffset (copy, index: 4)
                    v129 (ref,  index: 5)
                    parent13 (copy, index: 6)
                    selectionImageObject (copy, index: 7)
                    weaponIcon (copy, index: 8)
                    theme (copy, index: 9)
                ]]
                local v457 = if const v456 = if id then data.Get(id) else nil then data.Rarity(v456.rarity).color else colors.TextMuted
                local ui2 = ui.new("TextButton", {Name = id or "Default", Size = udim2FromOffset(v129, v129), BackgroundColor3 = Color3.new(1, 1, 1), AutoButtonColor = false, Text = "", LayoutOrder = layoutOrder, (ui.Corner(10)), Parent = parent13})
                ui2.SelectionImageObject = selectionImageObject

                local grad = ui.Gradient(v457:Lerp(colors.Panel, 0.62), colors.PanelLo, 115)
                grad.Parent = ui2

                local stroke = ui.Stroke(v457, 1.5, 0.4)
                stroke.Parent = ui2
                local icon = ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.9, 0.9), Parent = ui2})
                weaponIcon.Set(icon, a454, {outline = false, glow = false, skin = id or nil})
                local ui3 = ui.new("Frame", {Name = "Lock", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -3, 1, -3), Size = udim2FromOffset(18, 18), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.2, ZIndex = 3, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
                ui.Image(ui.Assets.Icons.Lock, {ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = udim2FromOffset(10, 10), ImageColor3 = colors.TextDim, Parent = ui3})
                local ui4 = ui.new("Frame", {Name = "Equipped", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 3, 0, -3), Size = udim2FromOffset(18, 18), BackgroundColor3 = colors.Success, ZIndex = 3, ui.Corner(theme.Radius.Pill), (ui.Stroke(colors.Void, 1.5, 0.2)), Parent = ui2})
                ui.Icon("check", 12, colors.Text, {ZIndex = 3, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = ui4})

                return {id = id, button = ui2, grad = grad, stroke = stroke, icon = icon, lock = ui3, check = ui4, scale = ui.GetScaleObj(ui2, "Pop")}
            end

            local function onChip(a465)
                --[[
                  name: onChip
                  line: 1589
                  upvalues:
                    v127 (ref,  index: 1)
                    id (ref,  index: 2)
                    skins (copy, index: 3)
                    a19 (copy, index: 4)
                    v395 (ref,  index: 5)
                    ui (copy, index: 6)
                    theme (copy, index: 7)
                ]]
                local v466 = v127
                if not v466 then
                    return
                end

                local id2 = a465.id
                id = id2

                if id2 and not skins.Owns(id2) then
                    a19.Sounds.Play("Select")
                    v395(v466)

                    return
                end

                local v468 = skins.Equipped(v466)

                if id2 == false and v468 == nil or id2 == v468 then
                    v395(v466)
                    return
                end

                ui.Pop(a465.button, 0.85, theme.Tween.PopSmall)
                a19.Sounds.Play("Equip")

                task.spawn(
                    function()
                        --[[
                          line: 1608
                          upvalues:
                            skins (copy, index: 1)
                            v466 (copy, index: 2)
                            id2 (copy, index: 3)
                            a19 (copy, index: 4)
                            ui (copy, index: 5)
                            a465 (copy, index: 6)
                        ]]
                        local v469, v470 = skins.Equip(v466, id2)
                        if not v469 then
                            a19.Sounds.Play("Error")
                            ui.Shake(a465.button, 5)
                            a19.Toast(v470 or "Couldn't equip that", "error")
                        end
                    end
                )
            end

            v395 = function(a471)
                --[[
                  line: 1617
                  upvalues:
                    weapon (ref,  index: 1)
                    skins (copy, index: 2)
                    data (copy, index: 3)
                    colors (copy, index: 4)
                    v112 (copy, index: 5)
                    v113 (copy, index: 6)
                    v114 (copy, index: 7)
                    weaponIcon (copy, index: 8)
                    ui22 (copy, index: 9)
                    ui23 (copy, index: 10)
                    ui24 (copy, index: 11)
                    v127 (ref,  index: 12)
                    id (ref,  index: 13)
                    v126 (copy, index: 14)
                    makeChip (copy, index: 15)
                    ui (copy, index: 16)
                    a19 (copy, index: 17)
                    v395 (ref,  index: 18)
                    onChip (copy, index: 19)
                    ui19 (copy, index: 20)
                    parent14 (copy, index: 21)
                    ui20 (copy, index: 22)
                    v451 (copy, index: 23)
                    ui21 (copy, index: 24)
                    RankArt (copy, index: 25)
                ]]
                local v472
                local v473
                weapon = a471
                local skin = skins.Equipped(a471)
                local v475 = skin and data.Get(skin) or nil
                local v476 = if v475 then data.Rarity(v475.rarity).color else colors.Accent
                v112.Color = ColorSequence.new(v476:Lerp(colors.Panel, 0.25), v476:Lerp(colors.Panel, 0.75))
                v113.Color = v476
                v113.Transparency = 0.1
                v114.ImageColor3 = v476
                weaponIcon.Set(ui22, a471, {outline = false, glow = false, skin = skin})
                local v477 = 1
                local v478 = 1

                for _, v480 in skins.Listed(a471) do
                    v478 += 1

                    if skins.Owns(v480.id) then
                        v477 += 1
                    end
                end

                ui23.Text = not v475 and "DEFAULT  ·  EQUIPPED"
                    or string.format("<font color=\"%s\">%s</font>  ·  EQUIPPED", string.format("#%02X%02X%02X", math.floor((v476.R * 255) + 0.5), math.floor((v476.G * 255) + 0.5), (math.floor((v476.B * 255) + 0.5))), string.upper(v475.name))
                ui24.Text = string.format("%d / %d OWNED", v477, v478)

                if v127 ~= a471 then
                    v127 = a471
                    id = nil

                    for _, v482 in v126 do
                        v482.button:Destroy()
                    end

                    table.clear(v126)
                    table.insert(v126, (makeChip(false, a471, 0)))

                    for layoutOrder, v484 in skins.Listed(a471) do
                        table.insert(v126, (makeChip(v484.id, a471, layoutOrder)))
                    end

                    for _, v486 in v126 do
                        v486.button.MouseEnter:Connect(
                            function()
                                --[[
                                  line: 1652
                                  upvalues:
                                    ui (copy, index: 1)
                                    a19 (copy, index: 2)
                                    id (ref,  index: 3)
                                    v486 (copy, index: 4)
                                    v395 (ref,  index: 5)
                                    a471 (copy, index: 6)
                                ]]
                                if ui.Touch then
                                    return
                                end

                                a19.Sounds.Play("Hover")
                                id = v486.id
                                v395(a471)
                            end
                        )

                        v486.button.Activated:Connect(
                            function()
                                --[[
                                  line: 1660
                                  upvalues:
                                    onChip (copy, index: 1)
                                    v486 (copy, index: 2)
                                ]]
                                onChip(v486)
                            end
                        )

                        v486.button.SelectionGained:Connect(
                            function()
                                --[[
                                  line: 1663
                                  upvalues:
                                    id (ref,  index: 1)
                                    v486 (copy, index: 2)
                                    v395 (ref,  index: 3)
                                    a471 (copy, index: 4)
                                ]]
                                id = v486.id
                                v395(a471)
                            end
                        )
                    end
                end

                local v487 = skins.Equipped(a471)
                local count = 0
                local count2 = 0

                for _, v491 in v126 do
                    local v492 = v491.id == false or skins.Owns(v491.id)

                    if v491.id then
                        count2 += 1

                        if v492 then
                            count += 1
                        end
                    end

                    local visible = not (v491.id ~= false or v487 ~= nil)
                        or v491.id ~= false and v491.id == v487
                    v491.lock.Visible = not v492
                    v491.check.Visible = visible
                    weaponIcon.SetDim(v491.icon, not v492)
                    v491.stroke.Thickness = visible and 2.5 or 1.5
                    v491.stroke.Transparency = visible and 0 or v492 and 0.45 or 0.75
                    v491.button.BackgroundTransparency = v492 and 0 or 0.4
                end

                local rich = a19.Loc.Rich
                local stringFormat = string.format
                local textMuted = colors.TextMuted
                rich(ui19, stringFormat("SKINS  <font color=\"%s\">·  %d / %d OWNED</font>", string.format("#%02X%02X%02X", math.floor((textMuted.R * 255) + 0.5), math.floor((textMuted.G * 255) + 0.5), (math.floor((textMuted.B * 255) + 0.5))), count, count2))

                if id == nil then
                    v473 = v487 or false
                else
                    v473 = id
                end

                local loc = a19.Loc
                parent14.Visible = false

                if v473 ~= false then
                    v472 = data.Get(v473)

                    if v472 then
                        local v498 = data.Rarity(v472.rarity)
                        local stringFormat2 = string.format
                        local color = v498.color
                        local text = stringFormat2("<font color=\"%s\">%s</font>  ·  %s", string.format("#%02X%02X%02X", math.floor((color.R * 255) + 0.5), math.floor((color.G * 255) + 0.5), (math.floor((color.B * 255) + 0.5))), string.upper(v472.name), loc.T(v498.name))

                        if v473 ~= v487 then
                            if not skins.Owns(v473) then
                                if const v502 = data.ChallengeFor(v472.id) then
                                    ui21.Text = string.format(v502.title .. "  ·  %d/%d", v502.goal, skins.ChallengeValue(v502.id), v502.goal)
                                    parent14.Visible = true
                                elseif v472.reward == "rank" and v472.rank then
                                    ui21.Text = string.format("REACH %s RANK", string.upper(RankArt.Ranks.Get(v472.rank).name))
                                    parent14.Visible = true
                                elseif data.SHOP then
                                    local v503 = data.Crate(v472.crate)
                                    ui21.Text = skins.InDaily(v473) and "IN TODAY'S SHOP"
                                        or not v503 and "SHOP"
                                        or v503.name
                                    parent14.Visible = true
                                end
                            end
                        else
                            text ..= string.format("  ·  <font color=\"%s\">%s</font>", v451, loc.T("EQUIPPED"))
                        end

                        ui20.Text = text
                    end
                else
                    local v504 = loc.T("DEFAULT")
                    local v505 = v487 ~= nil and ""
                        or string.format("  ·  <font color=\"%s\">%s</font>", v451, loc.T("EQUIPPED"))
                    ui20.Text = v504 .. v505
                end

                local v506 = 0

                if parent14.Visible then
                    local x
                    local textSize
                    v472, textSize = pcall(
                        function()
                            --[[
                              line: 1723
                              upvalues:
                                ui21 (copy, index: 1)
                            ]]
                            return game:GetService("TextService"):GetTextSize(ui21.Text, ui21.TextSize, Enum.Font.GothamBold, Vector2.new(1000, 100))
                        end
                    )

                    if v472 then
                        x = textSize.X
                    else
                        x = 120
                    end

                    v506 = x + 22
                end

                ui20.Size = UDim2.new(1, -v506, 0, ui20.Size.Y.Offset)
            end
        end

        parent14.MouseEnter:Connect(
            function()
                --[[
                  line: 1730
                  upvalues:
                    ui (copy, index: 1)
                    a19 (copy, index: 2)
                ]]
                if not ui.Touch then
                    a19.Sounds.Play("Hover")
                end
            end
        )

        parent14.Activated:Connect(
            function()
                --[[
                  line: 1735
                  upvalues:
                    id (ref,  index: 1)
                    a19 (copy, index: 2)
                    data (copy, index: 3)
                    skins (copy, index: 4)
                ]]
                local tab
                local id2 = id
                a19.Sounds.Play("Click")
                local v511 = type(id2) == "string" and data.Get(id2) or nil

                if v511 and data.ChallengeFor(v511.id) then
                    a19.MenuManager.Open("Mode")
                    return
                end

                if v511 and v511.reward == "rank" and v511.rank then
                    if a19.RankRoad and type(a19.RankRoad.Focus) == "function" then
                        a19.RankRoad.Focus(v511.rank)
                    end

                    a19.MenuManager.Open("Ranks")

                    return
                end

                local v512 = type(id2) == "string" and skins.InDaily(id2)
                local open = a19.MenuManager.Open
                local v514 = {}

                if v512 then
                    tab = "Daily"
                else
                    tab = "Crates"
                end

                v514.tab = tab
                open("Shop", v514)
            end
        )

        skins.Changed:Connect(
            function()
                --[[
                  line: 1753
                  upvalues:
                    v53 (copy, index: 1)
                    targets (copy, index: 2)
                    v391 (ref,  index: 3)
                    weaponIcon (copy, index: 4)
                    skins (copy, index: 5)
                    v250 (ref,  index: 6)
                ]]
                if not v53.IsOpen or #targets == 0 or v391 then
                    return
                end

                for _, v516 in targets do
                    if v516.rendered then
                        weaponIcon.Set(v516.icon, v516.id, {outline = false, glow = false, skin = skins.Equipped(v516.id)})
                        weaponIcon.SetDim(v516.icon, v516.state == "locked")
                    end
                end

                v250(true)
            end
        )

        local function layoutWindow()
            --[[
              name: layoutWindow
              line: 1768
              upvalues:
                ui (copy, index: 1)
                v53 (copy, index: 2)
                udim2FromOffset (copy, index: 3)
                ui2 (copy, index: 4)
                layoutPanel (copy, index: 5)
                parent (copy, index: 6)
                v131 (ref,  index: 7)
                parent17 (copy, index: 8)
                parent18 (copy, index: 9)
                parent19 (copy, index: 10)
                v149 (copy, index: 11)
                v150 (copy, index: 12)
                v151 (copy, index: 13)
                parent21 (copy, index: 14)
                ui25 (copy, index: 15)
                ui26 (copy, index: 16)
            ]]
            local v518
            local v519 = ui.CanvasSize()
            local v520 = ui.TopInset()
            local compact = ui.Compact

            if compact then
                v53.Holder.Size = udim2FromOffset(math.floor((math.clamp(v519.X - 24, 340, 1180))), (math.floor((math.clamp((v519.Y - v520) - 12, 300, 720)))))
            else
                v53.Holder.Size = udim2FromOffset(math.floor((math.clamp(v519.X - 160, 1180, 1400))), (math.floor((math.clamp((v519.Y - v520) - 40, 720, 940)))))
            end

            v53.Subtitle.Visible = true
            v53.Subtitle.TextSize = compact and 15 or 17
            ui2.TextSize = compact and 14 or 16
            local newUDim2 = UDim2.new
            local v523 = -(ui.WindowCloseSize() + 34)
            local v524 = compact and 18 or 22
            ui2.Position = newUDim2(1, v523, 0, v524)
            local v525 = v53.Holder.Size.X.Offset - 44
            local v526 = v53.Holder.Size.Y.Offset - 80 - 32
            local v527 = compact and 300 or math.clamp(math.floor(v525 * 0.28), 330, 390)
            local v528 = compact and 14 or 20
            layoutPanel(v527, v526, compact)
            parent.Position = udim2FromOffset(0, 0)
            v131 = (v525 - v527) - v528
            parent17.Position = udim2FromOffset(v527 + v528, 0)
            parent17.Size = UDim2.new(0, v131, 1, 0)
            local v529 = v131 - 12
            local v530 = compact and 92 or 104
            parent18.Size = UDim2.new(1, -12, 0, v530)
            local v531 = compact and 64 or 76
            local v532 = compact and 64 or 76
            parent19.Size = udim2FromOffset(v531, v532)
            local v533 = compact and 104 or 122
            local v534 = compact and 138 or 150
            local v535 = compact and 152 or 166
            v149.Instance.Size = udim2FromOffset(v533, 46)
            v150.Instance.Size = udim2FromOffset(v534, 46)
            v151.Instance.Size = udim2FromOffset(v535, 46)
            local v536 = (v533 + v534) + v535 + 20
            parent21.Size = udim2FromOffset(v536, 50)
            local v537 = compact and 64 or 76
            local v538 = v537 + 28
            local v539 = compact and 12 or 18
            ui25.Position = udim2FromOffset(v538, v539)
            ui25.TextSize = compact and 21 or 24
            local v540 = compact and 40 or 48
            ui26.Position = udim2FromOffset(v538, v540)
            local v541 = math.max(160, ((v529 - v538) - v536) - 28)

            if compact then
                v518 = 44
            else
                v518 = 42
            end

            ui26.Size = udim2FromOffset(v541, v518)
            ui26.TextSize = compact and 13 or 14
        end

        local function layoutGrid(a543)
            --[[
              name: layoutGrid
              line: 1809
              upvalues:
                v131 (ref,  index: 1)
                ui (copy, index: 2)
                targets (copy, index: 3)
                v249 (ref,  index: 4)
                economy (copy, index: 5)
                parent18 (copy, index: 6)
                udim2FromOffset (copy, index: 7)
                v141 (copy, index: 8)
                v142 (copy, index: 9)
                a19 (copy, index: 10)
                formattedText (copy, index: 11)
                theme (copy, index: 12)
                parent17 (copy, index: 13)
            ]]
            local v544
            local v545
            local v546 = v131 - 12
            local clampedValue = math.clamp(math.floor((v546 + 12) / 162), 2, 7)
            local flooredValue = math.floor((v546 - ((clampedValue - 1) * 12)) / clampedValue)

            if ui.Compact then
                v544 = 30
            else
                v544 = 34
            end

            local h = ui.Compact and 184 or 212
            local v550 = {owned = {}, locked = {}}
            local v551 = {}

            for v552, v553 in targets do
                v551[v553] = v552
                v249(v553)
                v553.section = v553.state ~= "locked" and "owned" or "locked"
                table.insert(v550[v553.section], v553)
            end

            table.sort(
                v550.owned,
                function(left, right)
                    --[[
                      line: 1824
                      upvalues:
                        v551 (copy, index: 1)
                    ]]
                    local v556 = left.state == "ready"

                    if v556 == (right.state == "ready") then
                        return v551[left] < v551[right]
                    end

                    return v556
                end
            )

            local function frac(a558)
                --[[
                  name: frac
                  line: 1831
                  upvalues:
                    economy (copy, index: 1)
                ]]
                local v559, v560 = economy.Progress(a558.id)
                return v559 / math.max(v560, 1), v560
            end

            table.sort(
                v550.locked,
                function(left, right)
                    --[[
                      line: 1835
                      upvalues:
                        economy (copy, index: 1)
                        v551 (copy, index: 2)
                    ]]
                    local v563, v564 = economy.Progress(left.id)
                    local v565 = v563 / math.max(v564, 1)
                    local v566 = v564
                    local v567, v568 = economy.Progress(right.id)
                    local v569 = v567 / math.max(v568, 1)
                    local v570 = v568

                    if v565 ~= v569 then
                        return v569 < v565
                    end

                    if v566 ~= v570 then
                        return v566 < v570
                    end

                    return v551[left] < v551[right]
                end
            )

            local v571 = 0
            local visible = economy.DropsAllowed()
            parent18.Visible = visible

            if visible then
                parent18.Position = udim2FromOffset(4, 4)
                v571 = parent18.Size.Y.Offset + 14
            end

            v545 = v571

            for _, v574 in v141 do
                local v575 = v550[v574]
                local v576 = v142[v574]
                v576.frame.Visible = 0 < #v575

                if 0 < #v575 then
                    local v577 = v574 ~= "owned" and "LOCKED" or "YOUR ITEMS"
                    a19.Loc.Rich(v576.title, string.format("%s  <font color=\"%s\">·  %d</font>", v577, formattedText, #v575))
                    v576.sub.TextSize = ui.Compact and 13 or 14
                    v576.frame.Size = UDim2.new(1, -8, 0, v544)
                    v576.frame.Position = udim2FromOffset(4, v545)
                    v545 += v544

                    for v578, v579 in v575 do
                        local v580 = false
                        local v581 = (v578 - 1) % clampedValue
                        v579.y = v545 + ((v578 - 1) // clampedValue * (h + 12))
                        v579.h = h
                        v579.visible = true
                        v579.holder.Visible = true
                        local position = udim2FromOffset((v581 * (flooredValue + 12)) + 4, v579.y + 4)

                        if a543 then
                            if v579.shown then
                                if v579.holder.Position == position then
                                    v580 = true
                                else
                                    ui.Tween(v579.holder, theme.Tween.Smooth, {Position = position})
                                end
                            else
                                v580 = true
                            end
                        else
                            v580 = true
                        end

                        if v580 then
                            v579.holder.Position = position
                        end

                        v579.holder.Size = udim2FromOffset(flooredValue, h)
                        v579.glow.Size = udim2FromOffset(math.floor(flooredValue * 1.05), 150)
                        v579.glow.Position = UDim2.new(0.5, 0, 0, math.floor((h - 88) / 2) + 6)
                    end

                    v545 += (math.ceil(#v575 / clampedValue) * (h + 12)) + 12
                end
            end

            for _, v584 in targets do
                v584.shown = v584.visible
            end

            parent17.CanvasSize = udim2FromOffset(0, v545 + 8)
        end

        do
            local function paintSummary()
                --[[
                  name: paintSummary
                  line: 1890
                  upvalues:
                    weaponInfo (copy, index: 1)
                    economy (copy, index: 2)
                    formattedText (copy, index: 3)
                    formattedText2 (copy, index: 4)
                    a19 (copy, index: 5)
                    ui2 (copy, index: 6)
                    skins (copy, index: 7)
                ]]
                local v586
                local count = 0
                local count2 = 0

                for _, v590 in weaponInfo.AllItems() do
                    count += 1

                    if economy.Owns(v590.id) then
                        count2 += 1
                    end
                end

                local v591 = economy.UpgradesReady()
                local v592 = string.format("%d / %d <font color=\"%s\">UNLOCKED</font>", count2, count, formattedText)

                if 0 < v591 then
                    local stringFormat = string.format
                    local v594 = v591 ~= 1 and "S" or ""
                    v592 ..= stringFormat("   <font color=\"%s\">·   %d UPGRADE%s READY</font>", formattedText2, v591, v594)
                end

                a19.Loc.Rich(ui2, v592)
                local v595
                v586, v595 = skins.OwnedCount()

                if 0 < v595 then
                    v590.Text ..= a19.Loc.T(string.format("   <font color=\"%s\">·   %d / %d SKINS</font>", formattedText, v586, v595))
                end
            end

            v250 = function(a596)
                --[[
                  line: 1911
                  upvalues:
                    layoutGrid (copy, index: 1)
                    v396 (ref,  index: 2)
                    paintShop (copy, index: 3)
                    paintSummary (copy, index: 4)
                    queueVisible (copy, index: 5)
                ]]
                layoutGrid(a596)
                v396()
                paintShop()
                paintSummary()
                task.defer(queueVisible)
            end
        end

        local function flashCard(a598, a599)
            --[[
              name: flashCard
              line: 1920
              upvalues:
                colors (copy, index: 1)
                ui (copy, index: 2)
            ]]
            a598.flash.BackgroundColor3 = a599 or colors.Accent
            a598.flash.BackgroundTransparency = 0.65
            local v600 = {BackgroundTransparency = 1}
            ui.Tween(a598.flash, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v600)
        end

        v251 = function(key, a602)
            --[[
              line: 1926
              upvalues:
                v247 (copy, index: 1)
                v248 (ref,  index: 2)
                id (ref,  index: 3)
                v249 (ref,  index: 4)
                v396 (ref,  index: 5)
                ui (copy, index: 6)
                ui3 (copy, index: 7)
                theme (copy, index: 8)
            ]]
            if not v247[key] then
                return
            end

            if key ~= v248 then
                id = nil
            end

            local v603 = v248 and v247[v248]
            v248 = key

            if v603 then
                v249(v603)
            end

            v249(v247[key])
            v396()

            if type(a602) ~= "table" or not a602.quiet then
                ui.Pop(ui3, 0.9, theme.Tween.PopSmall)
            end
        end

        local function shardBurst(a605)
            --[[
              name: shardBurst
              line: 1946
              upvalues:
                ui (copy, index: 1)
                udim2FromOffset (copy, index: 2)
                theme (copy, index: 3)
                parent3 (copy, index: 4)
            ]]
            local v606 = ui.Touch and 9 or 14

            for index = 1, v606 do
                local v608 = ((index / v606) * math.pi) * 2 + math.random() * 0.4
                local v609 = 0.32 + math.random() * 0.22
                local v610 = math.random(12, 22)
                local image = ui.Image
                local shard = ui.Assets.Fx.Shard
                local v613 = {ImageTransparency = 0.05, ZIndex = 7, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.52), Size = udim2FromOffset(v610, v610), Rotation = math.random(0, 360), ImageColor3 = if index % 3 == 0 then theme.Lighten(a605, 0.25) else a605}
                v613.Parent = parent3
                local v614 = image(shard, v613)
                local tweenInfo = TweenInfo.new(0.6 + (math.random() * 0.25), Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                ui.Tween(v614, tweenInfo, {ImageTransparency = 1, Position = UDim2.fromScale(0.5 + (math.cos(v608) * v609), 0.52 + ((math.sin(v608) * v609) * 0.9)), Rotation = v614.Rotation + math.random(-160, 160), Size = udim2FromOffset(v610 * 0.5, v610 * 0.5)})
                task.delay(
                    1,
                    function()
                        --[[
                          line: 1969
                          upvalues:
                            v614 (copy, index: 1)
                        ]]
                        v614:Destroy()
                    end
                )
            end
        end

        local function levelUpMoment(id, a618, a619)
            --[[
              name: levelUpMoment
              line: 1975
              upvalues:
                count (ref,  index: 1)
                v391 (ref,  index: 2)
                maxLevel (copy, index: 3)
                gold (copy, index: 4)
                success (copy, index: 5)
                v80 (copy, index: 6)
                ui4 (copy, index: 7)
                ui (copy, index: 8)
                parent2 (copy, index: 9)
                v65 (copy, index: 10)
                udim2FromOffset (copy, index: 11)
                shardBurst (copy, index: 12)
                v62 (copy, index: 13)
                ui3 (copy, index: 14)
                theme (copy, index: 15)
                a19 (copy, index: 16)
                parent4 (copy, index: 17)
                colors (copy, index: 18)
                ui5 (copy, index: 19)
                parent5 (copy, index: 20)
                ui6 (copy, index: 21)
                ui7 (copy, index: 22)
                v69 (copy, index: 23)
                v67 (copy, index: 24)
                economy (copy, index: 25)
                v89 (copy, index: 26)
                v91 (copy, index: 27)
                ui14 (copy, index: 28)
                v94 (copy, index: 29)
                parent8 (copy, index: 30)
                v247 (copy, index: 31)
                flashCard (copy, index: 32)
                v250 (ref,  index: 33)
            ]]
            local text
            count += 1
            local token = count
            v391 = {id = id, token = token}
            local v622 = maxLevel <= a619
            local v623 = if v622 then gold else success
            v80.SetColor(success)
            v80.Set(1, false, TweenInfo.new(0.18, Enum.EasingStyle.Quad))
            ui4.BackgroundColor3 = v623
            ui4.BackgroundTransparency = 0.55
            local v624 = {BackgroundTransparency = 1}
            ui.Tween(ui4, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v624)
            local offset = parent2.Size.X.Offset
            v65.ImageColor3 = v623
            v65.Size = udim2FromOffset(60, 60)
            v65.ImageTransparency = 0.15
            ui.Tween(v65, TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {ImageTransparency = 1, Size = udim2FromOffset(offset * 1.4, offset * 1.4)})
            shardBurst(v623)
            v62.ImageColor3 = v623
            v62.ImageTransparency = 0.2
            local v626 = {ImageTransparency = 0.5}
            ui.Tween(v62, TweenInfo.new(0.9, Enum.EasingStyle.Quad), v626)
            ui.Pop(ui3, 0.7, theme.Tween.Slam)
            a19.Sounds.Play("LevelUp")
            parent4.BackgroundColor3 = colors.Void
            parent4.BackgroundTransparency = 0.2
            ui5.Text = "LV"
            ui5.TextSize = 14
            ui5.TextColor3 = colors.TextDim
            ui5.Size = udim2FromOffset(22, 34)
            parent5.Visible = true
            parent4.Size = udim2FromOffset(70, 34)
            ui6.Text = tostring(a618)
            ui6.TextColor3 = colors.Text
            ui6.Position = UDim2.new()
            ui7.Text = tostring(a619)
            ui7.TextColor3 = gold
            ui7.Position = UDim2.fromScale(0, 1)
            v69.Color = gold
            v69.Transparency = 0

            task.delay(
                0.12,
                function()
                    --[[
                      line: 2016
                      upvalues:
                        token (copy, index: 1)
                        count (ref,  index: 2)
                        a19 (copy, index: 3)
                        ui (copy, index: 4)
                        ui6 (copy, index: 5)
                        ui7 (copy, index: 6)
                        parent4 (copy, index: 7)
                        theme (copy, index: 8)
                    ]]
                    if token ~= count then
                        return
                    end

                    a19.Sounds.Play("XP_Tick")
                    local tweenInfo = TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                    ui.Tween(ui6, tweenInfo, {Position = UDim2.fromScale(0, -1)})
                    ui.Tween(ui7, tweenInfo, {Position = UDim2.new()})

                    task.delay(
                        0.3,
                        function()
                            --[[
                              line: 2024
                              upvalues:
                                token (copy, index: 1)
                                count (ref,  index: 2)
                                ui (copy, index: 3)
                                parent4 (copy, index: 4)
                                theme (copy, index: 5)
                            ]]
                            if token == count then
                                ui.Pop(parent4, 1.45, theme.Tween.Slam)
                            end
                        end
                    )
                end
            )

            if v622 then
                text = "MAX LEVEL"
            else
                text = "LEVEL " .. a619
            end

            v67.Text = text
            v67.TextColor3 = if v622 then gold else theme.Lighten(success, 0.2)
            v67.Visible = true
            ui.Unfade(v67)
            ui.Pop(v67, 1.9, theme.Tween.Slam)
            local v628 = economy.BonusPercent(a619)
            local v629 = economy.BonusPercent((math.min(maxLevel, a619 + 1)))

            task.delay(
                0.25,
                function()
                    --[[
                      line: 2039
                      upvalues:
                        token (copy, index: 1)
                        count (ref,  index: 2)
                        v89 (copy, index: 3)
                        v628 (copy, index: 4)
                        v91 (copy, index: 5)
                        v629 (copy, index: 6)
                        ui (copy, index: 7)
                        ui14 (copy, index: 8)
                        v94 (copy, index: 9)
                        a619 (copy, index: 10)
                        v622 (copy, index: 11)
                        gold (copy, index: 12)
                        colors (copy, index: 13)
                        theme (copy, index: 14)
                    ]]
                    if token ~= count then
                        return
                    end

                    v89(v628)
                    v91(v629)
                    ui.Bump(ui14, 0.2)

                    for v630, v631 in v94 do
                        if v630 == a619 then
                            v631.BackgroundColor3 = if v622 then gold else colors.Accent
                            v631.BackgroundTransparency = 0
                            ui.Pop(v631, 1.8, theme.Tween.Slam)
                        end
                    end
                end
            )

            task.delay(
                0.35,
                function()
                    --[[
                      line: 2054
                      upvalues:
                        token (copy, index: 1)
                        count (ref,  index: 2)
                        economy (copy, index: 3)
                        id (copy, index: 4)
                        v80 (copy, index: 5)
                        v622 (copy, index: 6)
                        gold (copy, index: 7)
                        colors (copy, index: 8)
                        parent8 (copy, index: 9)
                    ]]
                    if token ~= count then
                        return
                    end

                    local v632, v633 = economy.Progress(id)
                    v80.Set(0, true)
                    local setColor = v80.SetColor
                    local v635 = if v622 then gold else colors.Accent
                    setColor(v635)
                    local set = v80.Set
                    local v637 = not (0 < v633) and 1 or v632 / v633
                    set(v637, false, TweenInfo.new(0.5, Enum.EasingStyle.Quint))
                    parent8.Text = v622 and "MAX" or string.format("%d / %d", v632, v633)
                end
            )

            if const v638 = v247[id] then
                flashCard(v638, v623)
                ui.Pop(v638.icon, 0.8, theme.Tween.PopSmall)
            end

            task.delay(
                1.15,
                function()
                    --[[
                      line: 2069
                      upvalues:
                        token (copy, index: 1)
                        count (ref,  index: 2)
                        ui (copy, index: 3)
                        v67 (copy, index: 4)
                    ]]
                    if token ~= count then
                        return
                    end

                    ui.FadeOut(v67, TweenInfo.new(0.3))
                end
            )

            task.delay(
                1.5,
                function()
                    --[[
                      line: 2075
                      upvalues:
                        token (copy, index: 1)
                        count (ref,  index: 2)
                        v391 (ref,  index: 3)
                        v67 (copy, index: 4)
                        ui (copy, index: 5)
                        v250 (ref,  index: 6)
                    ]]
                    if token ~= count then
                        return
                    end

                    v391 = nil
                    v67.Visible = false
                    ui.Unfade(v67)
                    v250(true)
                end
            )
        end

        v252 = function(id, a640, a641)
            --[[
              line: 2087
              upvalues:
                v394 (ref,  index: 1)
                economy (copy, index: 2)
                state (copy, index: 3)
                a19 (copy, index: 4)
                v391 (ref,  index: 5)
                count (ref,  index: 6)
                v396 (ref,  index: 7)
                ui (copy, index: 8)
                v248 (ref,  index: 9)
                v251 (ref,  index: 10)
                levelUpMoment (copy, index: 11)
                parent11 (copy, index: 12)
                v250 (ref,  index: 13)
            ]]
            if v394 or not economy.CanUpgrade(id) then
                return
            end

            if state.InMatch() then
                a19.Toast("Upgrade in the lobby", "warning")
                return
            end

            v394 = id
            local v642 = economy.Level(id)
            v391 = {id = id, token = count}
            v396()

            task.spawn(
                function()
                    --[[
                      line: 2101
                      upvalues:
                        economy (copy, index: 1)
                        id (copy, index: 2)
                        ui (copy, index: 3)
                        a640 (copy, index: 4)
                        a641 (copy, index: 5)
                        v394 (ref,  index: 6)
                        v248 (ref,  index: 7)
                        v251 (ref,  index: 8)
                        levelUpMoment (copy, index: 9)
                        v642 (copy, index: 10)
                        v391 (ref,  index: 11)
                        parent11 (copy, index: 12)
                        v250 (ref,  index: 13)
                        v396 (ref,  index: 14)
                    ]]
                    local v643, v644 = economy.Upgrade(id, "collection", ui.PressKind(a640, a641))
                    v394 = nil

                    if v643 then
                        if v248 ~= id then
                            v251(id, {quiet = true})
                        end

                        levelUpMoment(id, v642, (v644 or (v642 + 1)))
                    else
                        v391 = nil
                        ui.Shake(parent11, 6)
                        v250(true)
                    end

                    v396()
                end
            )
        end

        v100.Activated:Connect(
            function(a645)
                --[[
                  line: 2117
                  upvalues:
                    v248 (ref,  index: 1)
                    stateOf (copy, index: 2)
                    v252 (ref,  index: 3)
                    v100 (copy, index: 4)
                    economy (copy, index: 5)
                    a19 (copy, index: 6)
                    v396 (ref,  index: 7)
                ]]
                local v646 = v248
                if not v646 then
                    return
                end

                local v647 = stateOf(v646)

                if v647 == "ready" then
                    v252(v646, a645, v100.Instance)
                    return
                end

                if v647 == "locked" and not economy.RankAllows(v646) then
                    a19.Sounds.Play("Click")

                    if a19.RankRoad then
                        a19.RankRoad.Focus(economy.ItemRank(v646))
                    else
                        a19.EnsureScreen("RankRoad")

                        if a19.RankRoad then
                            a19.RankRoad.Focus(economy.ItemRank(v646))
                        end
                    end

                    a19.MenuManager.Open("Ranks")

                    return
                end

                if v647 == "locked" then
                    local v648 = economy.ItemKey(v646)

                    if economy.CanBuy(v648) then
                        economy.Buy(v648)
                        v396()
                    end
                end
            end
        )

        runService.Heartbeat:Connect(
            function()
                --[[
                  line: 2146
                  upvalues:
                    v53 (copy, index: 1)
                    targets (copy, index: 2)
                    v248 (ref,  index: 3)
                    stateOf (copy, index: 4)
                    v391 (ref,  index: 5)
                    v394 (ref,  index: 6)
                    scaleObj (copy, index: 7)
                    v99 (copy, index: 8)
                ]]
                if not v53.IsOpen then
                    return
                end

                local v649 = math.sin(os.clock() * 4.2) * 0.5 + 0.5

                for _, v651 in targets do
                    if v651.state == "ready" then
                        if not v651.visible then
                            continue
                        end

                        if v248 ~= v651.id then
                            v651.stroke.Transparency = (v649 * 0.45) + 0.1
                        end

                        v651.upScale.Scale = (v649 * 0.035) + 1
                        v651.upGlow.ImageTransparency = ((1 - v649) * 0.35) + 0.45
                    end
                end

                local v652 = v248

                if v652 and stateOf(v652) == "ready" and not v391 and v394 == nil then
                    scaleObj.Scale = (v649 * 0.025) + 1
                    v99.ImageTransparency = ((1 - v649) * 0.4) + 0.45

                    return
                end

                if scaleObj.Scale ~= 1 then
                    scaleObj.Scale = 1
                    v99.ImageTransparency = 1
                end
            end
        )

        local v653 = false

        do
            local v654 = {}

            local function stepAside(key: string, a657)
                --[[
                  name: stepAside
                  line: 2174
                  upvalues:
                    v654 (copy, index: 1)
                    v53 (copy, index: 2)
                    v653 (ref,  index: 3)
                    v393 (ref,  index: 4)
                    v250 (ref,  index: 5)
                    v248 (ref,  index: 6)
                    v247 (copy, index: 7)
                    flashCard (copy, index: 8)
                ]]
                local v658 = next(v654) ~= nil
                v654[key] = a657 and true or nil
                local v659 = next(v654) ~= nil

                if v659 == v658 then
                    return
                end

                if v659 and v53.IsOpen then
                    v53.Holder.Visible = false
                    return
                end

                if not v659 then
                    v53.Holder.Visible = true

                    if v53.IsOpen and v653 then
                        v393 = nil
                        v250(true)

                        if const v660 = v248 and v247[v248] then
                            flashCard(v660)
                        end
                    end
                end
            end

            economy.Changed:Connect(
                function()
                    --[[
                      line: 2195
                      upvalues:
                        v53 (copy, index: 1)
                        v653 (ref,  index: 2)
                        v391 (ref,  index: 3)
                        v250 (ref,  index: 4)
                        paintShop (copy, index: 5)
                    ]]
                    if v53.IsOpen and v653 and not v391 then
                        v250(true)
                        return
                    end

                    if v53.IsOpen and v653 then
                        paintShop()
                    end
                end
            )

            ui.Every(
                v53.Root,
                1,
                function()
                    --[[
                      line: 2203
                      upvalues:
                        v53 (copy, index: 1)
                        v653 (ref,  index: 2)
                        economy (copy, index: 3)
                        paintShop (copy, index: 4)
                    ]]
                    if v53.IsOpen and v653 and economy.OfferLeft() then
                        paintShop()
                    end
                end
            )

            economy.CelebrationChanged:Connect(
                function(a661)
                    --[[
                      line: 2210
                      upvalues:
                        stepAside (copy, index: 1)
                    ]]
                    stepAside("unlock", a661)
                end
            )
            economy.RevealChanged:Connect(
                function(a662)
                    --[[
                      line: 2213
                      upvalues:
                        stepAside (copy, index: 1)
                    ]]
                    stepAside("reveal", a662)
                end
            )
        end

        economy.Event:Connect(
            function(a663, a664)
                --[[
                  line: 2216
                  upvalues:
                    v53 (copy, index: 1)
                    v247 (copy, index: 2)
                    v251 (ref,  index: 3)
                ]]
                if a663 == "Unlocked" and type(a664.item) == "string" and v53.IsOpen and v247[a664.item] then
                    v251(a664.item, {quiet = true})
                end
            end
        )

        do
            local function isGamepad()
                --[[
                  name: isGamepad
                  line: 2222
                  upvalues:
                    ui (copy, index: 1)
                ]]
                return ui.Gamepad
            end
        end

        local function firstTarget()
            --[[
              name: firstTarget
              line: 2225
              upvalues:
                targets (copy, index: 1)
            ]]
            local v667

            for _, v669 in targets do
                if v669.visible then
                    if not v667
                        or v669.y < v667.y
                        or v669.y == v667.y
                            and v669.holder.Position.X.Offset < v667.holder.Position.X.Offset
                    then
                        v667 = v669
                    end
                end
            end

            return v667 and v667.holder or nil
        end

        do
            local function defaultSelection()
                --[[
                  name: defaultSelection
                  line: 2235
                  upvalues:
                    economy (copy, index: 1)
                    v247 (copy, index: 2)
                    firstTarget (copy, index: 3)
                ]]
                local v671 = economy.ReadyList()

                if v671[1] then
                    return v671[1]
                end

                local v672 = economy.Spotlight()

                if v672 and v247[v672] then
                    return v672
                end

                local v673 = firstTarget()

                return v673 and v673.Name or nil
            end
        end

        a19.MenuManager.Register(
            "Collection",
            {
                open = (function(a674)
                    --[[
                      name: open
                      line: 2249
                      upvalues:
                        layoutWindow (copy, index: 1)
                        v653 (ref,  index: 2)
                        weaponInfo (copy, index: 3)
                        makeCard (copy, index: 4)
                        targets (copy, index: 5)
                        v247 (copy, index: 6)
                        v393 (ref,  index: 7)
                        id (ref,  index: 8)
                        ancestor (copy, index: 9)
                        v8 (ref,  index: 10)
                        textChatService (copy, index: 11)
                        starterGui (copy, index: 12)
                        v53 (copy, index: 13)
                        economy (copy, index: 14)
                        openOdds (copy, index: 15)
                        layoutGrid (copy, index: 16)
                        v248 (ref,  index: 17)
                        firstTarget (copy, index: 18)
                        v250 (ref,  index: 19)
                        parent17 (copy, index: 20)
                        v131 (ref,  index: 21)
                        ui (copy, index: 22)
                        flashCard (copy, index: 23)
                        queueVisible (copy, index: 24)
                        udim2FromOffset (copy, index: 25)
                        guiService (copy, index: 26)
                    ]]
                    layoutWindow()

                    if not v653 then
                        v653 = true

                        for _, v676 in weaponInfo.AllItems() do
                            local card = makeCard(v676)
                            table.insert(targets, card)
                            v247[v676.id] = card
                        end
                    end

                    v393 = nil
                    id = nil
                    ancestor.Visible = false

                    if not v8 then
                        local v678 = {}

                        pcall(
                            function()
                                --[[
                                  line: 46
                                  upvalues:
                                    textChatService (copy, index: 1)
                                    v678 (copy, index: 2)
                                    starterGui (copy, index: 3)
                                ]]
                                if textChatService.ChatVersion ~= Enum.ChatVersion.TextChatService then
                                    v678.core = starterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat)
                                    starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
                                else
                                    local chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration")
                                    local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

                                    if chatWindowConfiguration then
                                        v678.window = chatWindowConfiguration.Enabled
                                        chatWindowConfiguration.Enabled = false
                                    end

                                    if chatInputBarConfiguration then
                                        v678.bar = chatInputBarConfiguration.Enabled
                                        chatInputBarConfiguration.Enabled = false
                                    end
                                end
                            end
                        )

                        v8 = v678
                    end

                    v53:Open()
                    local focus = type(a674) == "table"
                        and type(a674.focus) == "string"
                        and v247[a674.focus]
                        and a674.focus
                        or nil

                    if type(a674) == "table" and a674.odds == true and economy.DropsAllowed() then
                        task.delay(0.15, openOdds)
                    end

                    task.defer(
                        function()
                            --[[
                              line: 2268
                              upvalues:
                                targets (copy, index: 1)
                                layoutGrid (copy, index: 2)
                                v248 (ref,  index: 3)
                                focus (copy, index: 4)
                                economy (copy, index: 5)
                                v247 (copy, index: 6)
                                firstTarget (copy, index: 7)
                                v250 (ref,  index: 8)
                                parent17 (copy, index: 9)
                                v131 (ref,  index: 10)
                                ui (copy, index: 11)
                                flashCard (copy, index: 12)
                                queueVisible (copy, index: 13)
                                udim2FromOffset (copy, index: 14)
                                guiService (copy, index: 15)
                            ]]
                            local v682

                            for _, v684 in targets do
                                v684.shown = false
                            end

                            layoutGrid(false)
                            local v685 = focus

                            if focus then
                                v685 = focus
                            elseif const v686 = if 0 < economy.UpgradesReady() then nil else v248 then
                                v685 = v686
                            else
                                local v687 = economy.ReadyList()

                                if v687[1] then
                                    v685 = v687[1]
                                else
                                    v687 = economy.Spotlight()

                                    if v687 and v247[v687] then
                                        v685 = v687
                                    else
                                        local v688 = firstTarget()
                                        v685 = v688 and v688.Name or nil
                                    end
                                end
                            end

                            v248 = v685
                            v250(false)

                            if v248 then
                                v682 = v247[v248]
                                v682 = v682 or nil
                            else
                                v682 = nil
                            end

                            local y = 0

                            if v682 and focus then
                                local v690
                                local v691 = math.max(parent17.AbsoluteSize.X / math.max(v131, 1), 0.01)
                                local v692 = math.max(0, parent17.AbsoluteCanvasSize.Y - parent17.AbsoluteWindowSize.Y)

                                if ui.Compact then
                                    v690 = 30
                                else
                                    v690 = 34
                                end

                                y = math.min(math.max(0, (v682.y - v690) - 4) * v691, v692)
                                task.delay(
                                    0.25,
                                    function()
                                        --[[
                                          line: 2284
                                          upvalues:
                                            flashCard (copy, index: 1)
                                            v682 (copy, index: 2)
                                        ]]
                                        flashCard(v682)
                                    end
                                )
                            end

                            parent17.CanvasPosition = Vector2.new(0, y)
                            queueVisible()
                            local v693 = 0
                            local v694 = v693

                            for _, v696 in targets do
                                if v696.visible and v696.y < 520 then
                                    v696.inner.Position = UDim2.fromScale(0.5, 0.5) + udim2FromOffset(0, 14)
                                    ui.Tween(v696.inner, TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, (math.min(v694 * 0.018, 0.2))), {Position = UDim2.fromScale(0.5, 0.5)})
                                    v694 += 1
                                end
                            end

                            if ui.Gamepad then
                                guiService.SelectedObject = if v682 then v682.holder else firstTarget()
                            end
                        end
                    )
                end),
                close = (function(a697)
                    --[[
                      name: close
                      line: 2304
                      upvalues:
                        v8 (ref,  index: 1)
                        textChatService (copy, index: 2)
                        starterGui (copy, index: 3)
                        ancestor (copy, index: 4)
                        guiService (copy, index: 5)
                        v53 (copy, index: 6)
                    ]]
                    if const v698 = v8 then
                        v8 = nil

                        pcall(
                            function()
                                --[[
                                  line: 71
                                  upvalues:
                                    textChatService (copy, index: 1)
                                    v698 (copy, index: 2)
                                    starterGui (copy, index: 3)
                                ]]
                                local chatWindowConfiguration = textChatService:FindFirstChildOfClass("ChatWindowConfiguration")
                                local chatInputBarConfiguration = textChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

                                if chatWindowConfiguration and v698.window ~= nil then
                                    chatWindowConfiguration.Enabled = v698.window
                                end

                                if chatInputBarConfiguration and v698.bar ~= nil then
                                    chatInputBarConfiguration.Enabled = v698.bar
                                end

                                if v698.core ~= nil then
                                    starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, v698.core)
                                end
                            end
                        )
                    end

                    ancestor.Visible = false
                    local selectedObject = guiService.SelectedObject

                    if selectedObject and selectedObject:IsDescendantOf(v53.Root) then
                        guiService.SelectedObject = nil
                    end

                    v53:Close(a697)
                end),
                back = (function()
                    --[[
                      name: back
                      line: 2314
                      upvalues:
                        ancestor (copy, index: 1)
                        guiService (copy, index: 2)
                        v149 (copy, index: 3)
                    ]]
                    if not ancestor.Visible then
                        return false
                    end

                    if ancestor.Visible then
                        ancestor.Visible = false
                        local selectedObject = guiService.SelectedObject

                        if selectedObject and selectedObject:IsDescendantOf(ancestor) then
                            guiService.SelectedObject = v149.Instance
                        end
                    end

                    return true
                end)
            }
        )

        v53.Closed:Connect(restoreChat)

        state.PlayerStateChanged:Connect(
            function(a703)
                --[[
                  line: 2323
                  upvalues:
                    a19 (copy, index: 1)
                ]]
                if a703 == "Match" and a19.MenuManager.IsOpen("Collection") then
                    a19.MenuManager.Close("Collection", true)
                end
            end
        )

        do
            local function relayout()
                --[[
                  name: relayout
                  line: 2328
                  upvalues:
                    v53 (copy, index: 1)
                    layoutWindow (copy, index: 2)
                    v393 (ref,  index: 3)
                    v250 (ref,  index: 4)
                ]]
                if v53.IsOpen then
                    layoutWindow()
                    v53.Refit()
                    v393 = nil
                    task.defer(v250)
                end
            end

            ui.LayoutChanged:Connect(relayout)
            ui.OnResize(relayout)
        end

        a19.Debug.collection = function(a705, focus: number, a707, a708)
            --[[
              line: 2343
              upvalues:
                v248 (ref,  index: 1)
                a19 (copy, index: 2)
                v251 (ref,  index: 3)
                v100 (copy, index: 4)
                economy (copy, index: 5)
                paintShop (copy, index: 6)
                openOdds (copy, index: 7)
                ancestor (copy, index: 8)
                guiService (copy, index: 9)
                v149 (copy, index: 10)
                parent17 (copy, index: 11)
                v247 (copy, index: 12)
                firstTarget (copy, index: 13)
                levelUpMoment (copy, index: 14)
                targets (copy, index: 15)
                v53 (copy, index: 16)
                parent18 (copy, index: 17)
                parent23 (copy, index: 18)
                v391 (ref,  index: 19)
                v131 (ref,  index: 20)
            ]]
            local v709

            if type(focus) ~= "string" then
                v709 = v248
            else
                v709 = focus
            end

            if a705 == "open" then
                local v710
                local open = a19.MenuManager.Open

                if type(focus) ~= "string" then
                    v710 = nil
                else
                    v710 = {focus = focus}
                end

                open("Collection", v710)
            elseif a705 == "select" and type(focus) == "string" then
                v251(focus)
            elseif a705 == "upgrade" and v709 then
                if v248 ~= v709 then
                    v251(v709, {quiet = true})
                end

                v100.Activated:Fire(a707, 0)
            elseif a705 == "unlock" and v709 then
                if v248 ~= v709 then
                    v251(v709, {quiet = true})
                end

                v100.Activated:Fire()
            elseif a705 == "buy" then
                local v712 = focus ~= 5 and 1 or 5

                if economy.DropsAllowed() then
                    economy.Buy(economy.DropKey(v712))
                    paintShop()
                end
            elseif a705 == "odds" then
                openOdds()
            elseif a705 == "closeOdds" then
                if ancestor.Visible then
                    ancestor.Visible = false
                    local selectedObject = guiService.SelectedObject

                    if selectedObject and selectedObject:IsDescendantOf(ancestor) then
                        guiService.SelectedObject = v149.Instance
                    end
                end
            elseif a705 == "scroll" and type(focus) == "number" then
                parent17.CanvasPosition = Vector2.new(0, focus)
            elseif a705 == "gamepad" then
                guiService.SelectedObject = v248 and v247[v248] and v247[v248].holder or firstTarget()
            elseif a705 == "mock" then
                local setMock = economy.SetMock
                local v715 = if focus == false then nil else focus
                setMock(v715)
            elseif a705 == "reveal" then
                economy.SetRevealShowing(focus == true)
            elseif a705 == "levelup" and type(focus) == "string" then
                if v248 ~= focus then
                    v251(focus, {quiet = true})
                end

                levelUpMoment(focus, (tonumber(a707) or 1), (tonumber(a708) or 2))
            end

            local count = 0
            local count2 = 0
            local v718 = {locked = 0, owned = 0, ready = 0, max = 0}

            for _, v720 in targets do
                if v720.rendered then
                    count += 1
                end

                v718[v720.state] = (v718[v720.state] or 0) + 1
            end

            for _, descendant in v53.Root:GetDescendants() do
                if descendant:IsA("ViewportFrame") then
                    count2 += 1
                end
            end

            local progress
            local level
            local v725, v726 = false, false
            local v727 = v248
            local v728 = 0
            local v729 = 0
            local v730 = "?"

            if v727 then
                v728, v729, v730 = economy.Progress(v727)
            end

            local v731 = {open = v53.IsOpen, selected = v727 or false}

            if v727 then
                level = economy.Level(v727)

                if not level then
                    v725 = true
                end
            else
                v725 = true
            end

            if v725 then
                level = false
            end

            v731.level = level

            if v727 then
                progress = string.format("%d/%d %s", v728, v729, v730)

                if not progress then
                    v726 = true
                end
            else
                v726 = true
            end

            if v726 then
                progress = false
            end

            local gamepadSelected
            v731.progress = progress
            v731.action = v100.Label.Text
            v731.actionEnabled = v100.Enabled
            v731.cards = #targets
            v731.rendered = count
            v731.viewports = count2
            v731.locked = v718.locked
            v731.owned = v718.owned
            v731.ready = v718.ready
            v731.max = v718.max
            v731.shop = parent18.Visible
            v731.odds = ancestor.Visible
            v731.oddsRows = #parent23:GetChildren()
            v731.animating = v391 ~= nil
            v731.grid = string.format("%dx%d", v131, (math.floor(parent17.AbsoluteWindowSize.Y / math.max(parent17.AbsoluteSize.X / math.max(v131, 1), 0.01))))
            v731.canvas = math.floor(parent17.CanvasSize.Y.Offset)

            if guiService.SelectedObject then
                gamepadSelected = guiService.SelectedObject:GetFullName()
            else
                gamepadSelected = false
            end

            v731.gamepadSelected = gamepadSelected
            v731.mock = economy.Mock ~= nil

            return v731
        end
    end
end

return v7