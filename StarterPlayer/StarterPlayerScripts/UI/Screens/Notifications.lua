local v1 = {}
local v2 = {info = "Notify", success = "Select", warning = "Notify", error = "Error", keys = "Coin", tickets = "Coin", shards = "Select", cosmetic = "Select"}

function v1.Init(a3)
    --[[
      name: Init
      line: 17
      upvalues:
        v2 (copy, index: 1)
    ]]
    local ui = a3.UI
    local theme = a3.Theme
    local state = a3.State
    local colors = theme.Colors
    local fonts = theme.Fonts
    local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
    local wallet = a3.Wallet
    local v11 = {info = colors.Accent, success = colors.Success, warning = colors.Warning, error = colors.Danger, keys = SkinArt.KEY_GOLD, cosmetic = colors.Gold}

    if wallet then
        v11.tickets = wallet.COLORS.tickets
        v11.shards = wallet.COLORS.shards or colors.Accent
    end

    local parent = ui.new("Frame", {Name = "Toasts", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 120), Size = UDim2.fromOffset(640, 200), (ui.List(Enum.FillDirection.Vertical, 6, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Top)), Parent = a3.Canvas.Overlay})
    local v13 = false
    local v14 = {}

    local function shown(a16)
        --[[
          name: shown
          line: 39
        ]]
        local v17
        v17 = a16

        while v17 and not v17:IsA("PlayerGui") do
            if v17:IsA("GuiObject") and not v17.Visible then
                return false
            end

            if v17:IsA("ScreenGui") and not v17.Enabled then
                return false
            end

            v17 = v17.Parent
        end

        local v18 = v17 ~= nil
        return v18
    end

    local function place()
        --[[
          name: place
          line: 51
          upvalues:
            ui (copy, index: 1)
            v13 (ref,  index: 2)
            parent (copy, index: 3)
            v14 (copy, index: 4)
            shown (copy, index: 5)
        ]]
        local v20 = ui.TopInset() + 4

        if not v13 then
            local y = parent.Parent.AbsolutePosition.Y
            local v22 = math.max(ui.Scale, 0.01)

            for _, v24 in v14 do
                if v24.Parent then
                    if not shown(v24) then
                        continue
                    end

                    if not (0 < v24.AbsoluteSize.Y) then
                        continue
                    end

                    v20 = math.max(v20, math.ceil(((v24.AbsolutePosition.Y + v24.AbsoluteSize.Y) - y) / v22) + 8)
                end
            end
        end

        parent.Position = UDim2.new(0.5, 0, 0, v20)
    end

    a3.MenuManager.Changed:Connect(
        function(a25)
            --[[
              line: 64
              upvalues:
                v13 (ref,  index: 1)
                place (copy, index: 2)
            ]]
            v13 = a25 ~= nil
            place()
        end
    )

    function a3.ToastAvoid(key, value)
        --[[
          name: ToastAvoid
          line: 68
          upvalues:
            v14 (copy, index: 1)
            place (copy, index: 2)
        ]]
        v14[key] = value
        place()
    end

    ui.LayoutChanged:Connect(place)
    ui.TopInsetChanged:Connect(place)
    place()
    local v28 = {}
    local v29 = nil
    local v30 = {}
    local count = 0

    local function newRow()
        --[[
          name: newRow
          line: 83
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            fonts (copy, index: 3)
            SkinArt (copy, index: 4)
            wallet (copy, index: 5)
            a3 (copy, index: 6)
            v29 (ref,  index: 7)
        ]]
        local ui2 = ui.new("Frame", {Name = "Toast", Size = UDim2.fromOffset(0, 44), AutomaticSize = Enum.AutomaticSize.X})
        local ui3 = ui.new("Frame", {Name = "Inner", Size = UDim2.fromOffset(0, 44), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.12, ui.Corner(10), ui.Stroke(colors.Stroke, 1.5, 0.7), (ui.Padding(0, 18, 0, 22)), Parent = ui2})
        local bar = ui.new("Frame", {Name = "Accent", Position = UDim2.fromOffset(-14, 8), Size = UDim2.new(0, 5, 1, -16), BackgroundColor3 = colors.Accent, (ui.Corner(3)), Parent = ui3})
        local label = ui.new("TextLabel", {Name = "Text", AutoLocalize = false, TextSize = 20, Size = UDim2.fromScale(0, 1), AutomaticSize = Enum.AutomaticSize.X, FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = ui3})
        ui.new("UISizeConstraint", {MaxSize = Vector2.new(620, 44), Parent = ui3})
        label.TextTruncate = Enum.TextTruncate.AtEnd
        local v37 = SkinArt.KeyIcon(22, nil, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Parent = ui3})
        v37.Visible = false
        local icons = {keys = v37}

        if wallet then
            for _, v40 in {"tickets", "shards"} do
                local v41 = wallet.Icon(v40, 24, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Parent = ui3})
                v41.Visible = false
                icons[v40] = v41
            end
        end

        local btn = ui.new("TextButton", {Name = "Hit", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = false, Visible = false, ZIndex = 5, Position = UDim2.fromOffset(-22, -2), Size = UDim2.new(1, 40, 1, 4), Parent = ui3})
        ui.TrackPress(btn)
        local v43 = {text = "", shown = "", suffix = "", action = nil, count = 1, expire = 0, token = 0, holder = ui2, inner = ui3, bar = bar, label = label, icon = v37, icons = icons, btn = btn}

        btn.Activated:Connect(
            function()
                --[[
                  line: 136
                  upvalues:
                    v43 (copy, index: 1)
                    a3 (copy, index: 2)
                    v29 (ref,  index: 3)
                ]]
                if const action = v43.action then
                    v43.action = nil
                    a3.Sounds.Play("Click")
                    v29(v43)
                    task.spawn(action.go)
                end
            end
        )

        return v43
    end

    local function release(target)
        --[[
          name: release
          line: 148
          upvalues:
            v28 (copy, index: 1)
            v30 (copy, index: 2)
        ]]
        if const index = table.find(v28, target) then
            table.remove(v28, index)
        end

        target.holder.Parent = nil
        table.insert(v30, target)
    end

    v29 = function(target)
        --[[
          line: 157
          upvalues:
            ui (copy, index: 1)
            v28 (copy, index: 2)
            v30 (copy, index: 3)
        ]]
        target.token += 1
        local token = target.token
        ui.FadeOut(target.inner, TweenInfo.new(0.2))

        task.delay(
            0.22,
            function()
                --[[
                  line: 161
                  upvalues:
                    target (copy, index: 1)
                    token (copy, index: 2)
                    v28 (copy, index: 3)
                    v30 (copy, index: 4)
                ]]
                if target.token == token then
                    local target2 = target

                    if const index = table.find(v28, target2) then
                        table.remove(v28, index)
                    end

                    target2.holder.Parent = nil
                    table.insert(v30, target2)
                end
            end
        )
    end

    local timestamp = -math.huge

    local function esc(text: string)
        --[[
          name: esc
          line: 169
        ]]
        return (string.gsub(string.gsub(string.gsub(text, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"))
    end

    local function hex(a56)
        --[[
          name: hex
          line: 172
        ]]
        return string.format("#%02X%02X%02X", math.floor((a56.R * 255) + 0.5), math.floor((a56.G * 255) + 0.5), (math.floor((a56.B * 255) + 0.5)))
    end

    local function toast(a58, key, a60, action)
        --[[
          name: toast
          line: 175
          upvalues:
            v11 (copy, index: 1)
            a3 (copy, index: 2)
            place (copy, index: 3)
            v28 (copy, index: 4)
            ui (copy, index: 5)
            v29 (ref,  index: 6)
            v30 (copy, index: 7)
            newRow (copy, index: 8)
            count (ref,  index: 9)
            colors (copy, index: 10)
            parent (copy, index: 11)
            timestamp (ref,  index: 12)
            v2 (copy, index: 13)
        ]]
        if type(a58) ~= "string" or a58 == "" then
            return
        end

        local suffix
        local iconKey = if key and v11[key] then key else "info"
        local text = a3.Loc.T(a58)
        place()

        for _, v66 in v28 do
            if v66.text == text then
                v66.count += 1

                if action then
                    v66.action = action
                end

                v66.label.Text = v66.shown .. "  ×" .. v66.count .. v66.suffix
                v66.expire = os.clock() + 3.5
                ui.Bump(v66.label, 0.08)

                return
            end
        end

        if 3 <= #v28 then
            v29(v28[1])
            table.remove(v28, 1)
        end

        local v67 = table.remove(v30) or newRow()
        v67.token += 1
        local token = v67.token
        count += 1
        v67.text = text
        v67.count = 1
        local timestamp2 = os.clock()
        v67.expire = timestamp2 + ((iconKey ~= "error" and (action and 5 or 3.5)) or 3)
        v67.action = action
        v67.label.RichText = action ~= nil
        v67.shown = if action then string.gsub(string.gsub(string.gsub(text, "&", "&amp;"), "<", "&lt;"), ">", "&gt;") else text

        if action then
            local stringFormat = string.format
            local accent = colors.Accent
            local formattedText = string.format("#%02X%02X%02X", math.floor((accent.R * 255) + 0.5), math.floor((accent.G * 255) + 0.5), (math.floor((accent.B * 255) + 0.5)))
            local text2 = a3.Loc.T(action.text)
            suffix = stringFormat("   <font color=\"%s\">%s ›</font>", formattedText, (string.gsub(string.gsub(string.gsub(text2, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")))
        else
            suffix = ""
        end

        v67.suffix = suffix
        v67.label.Text = v67.shown .. v67.suffix
        v67.btn.Visible = action ~= nil
        v67.bar.BackgroundColor3 = v11[iconKey]

        for v74, icon in v67.icons do
            icon.Visible = v74 == iconKey
        end

        local label = v67.label
        local udim2FromOffset = UDim2.fromOffset
        local v78 = v67.icons[iconKey] and 30 or 0
        label.Position = udim2FromOffset(v78, 0)
        v67.holder.LayoutOrder = count
        v67.holder.Parent = parent
        table.insert(v28, v67)
        ui.Enter(v67.inner, Vector2.new(0, -12), 0, UDim2.new())

        if a60 ~= true and 1 <= os.clock() - timestamp then
            timestamp = os.clock()
            a3.Sounds.Play(v2[iconKey])
        end

        task.spawn(
            function()
                --[[
                  line: 225
                  upvalues:
                    v67 (copy, index: 1)
                    token (copy, index: 2)
                    v29 (ref,  index: 3)
                ]]
                while v67.token == token do
                    local timestamp = os.clock()

                    if not (timestamp < v67.expire) then
                        break
                    end

                    task.wait(0.25)
                end

                if v67.token == token then
                    v29(v67)
                end
            end
        )
    end

    a3.Toast = toast
    state.Notify:Connect(toast)
end

return v1