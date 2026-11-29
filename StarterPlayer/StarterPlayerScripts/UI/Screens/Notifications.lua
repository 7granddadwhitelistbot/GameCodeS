local v1 = {}
local v2 = {info = "Notify", success = "Select", warning = "Notify", error = "Error", keys = "Coin"}

function v1.Init(a3)
    --[[
      name: Init
      line: 15
      upvalues:
        v2 (copy, index: 1)
    ]]
    local ui = a3.UI
    local theme = a3.Theme
    local state = a3.State
    local colors = theme.Colors
    local fonts = theme.Fonts
    local SkinArt = require(script.Parent.Parent:WaitForChild("SkinArt"))
    local v10 = {info = colors.Accent, success = colors.Success, warning = colors.Warning, error = colors.Danger, keys = SkinArt.KEY_GOLD}
    local parent = ui.new("Frame", {Name = "Toasts", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 120), Size = UDim2.fromOffset(640, 200), (ui.List(Enum.FillDirection.Vertical, 6, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Top)), Parent = a3.Canvas.Overlay})
    local v12 = false
    local v13 = {}

    local function shown(a15)
        --[[
          name: shown
          line: 32
        ]]
        local v16
        v16 = a15

        while v16 and not v16:IsA("PlayerGui") do
            if v16:IsA("GuiObject") and not v16.Visible then
                return false
            end

            if v16:IsA("ScreenGui") and not v16.Enabled then
                return false
            end

            v16 = v16.Parent
        end

        local v17 = v16 ~= nil
        return v17
    end

    local function place()
        --[[
          name: place
          line: 44
          upvalues:
            ui (copy, index: 1)
            v12 (ref,  index: 2)
            parent (copy, index: 3)
            v13 (copy, index: 4)
            shown (copy, index: 5)
        ]]
        local v19 = ui.TopInset() + 4

        if not v12 then
            local y = parent.Parent.AbsolutePosition.Y
            local v21 = math.max(ui.Scale, 0.01)

            for _, v23 in v13 do
                if v23.Parent then
                    if not shown(v23) then
                        continue
                    end

                    if not (0 < v23.AbsoluteSize.Y) then
                        continue
                    end

                    v19 = math.max(v19, math.ceil(((v23.AbsolutePosition.Y + v23.AbsoluteSize.Y) - y) / v21) + 8)
                end
            end
        end

        parent.Position = UDim2.new(0.5, 0, 0, v19)
    end

    a3.MenuManager.Changed:Connect(
        function(a24)
            --[[
              line: 57
              upvalues:
                v12 (ref,  index: 1)
                place (copy, index: 2)
            ]]
            v12 = a24 ~= nil
            place()
        end
    )

    function a3.ToastAvoid(key, value)
        --[[
          name: ToastAvoid
          line: 61
          upvalues:
            v13 (copy, index: 1)
            place (copy, index: 2)
        ]]
        v13[key] = value
        place()
    end

    ui.LayoutChanged:Connect(place)
    ui.TopInsetChanged:Connect(place)
    place()
    local v27 = {}
    local v28 = {}
    local count = 0

    local function newRow()
        --[[
          name: newRow
          line: 74
          upvalues:
            ui (copy, index: 1)
            colors (copy, index: 2)
            fonts (copy, index: 3)
            SkinArt (copy, index: 4)
        ]]
        local ui2 = ui.new("Frame", {Name = "Toast", Size = UDim2.fromOffset(0, 44), AutomaticSize = Enum.AutomaticSize.X})
        local ui3 = ui.new("Frame", {Name = "Inner", Size = UDim2.fromOffset(0, 44), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.12, ui.Corner(10), ui.Stroke(colors.Stroke, 1.5, 0.7), (ui.Padding(0, 18, 0, 22)), Parent = ui2})
        local bar = ui.new("Frame", {Name = "Accent", Position = UDim2.fromOffset(-14, 8), Size = UDim2.new(0, 5, 1, -16), BackgroundColor3 = colors.Accent, (ui.Corner(3)), Parent = ui3})
        local label = ui.new("TextLabel", {Name = "Text", AutoLocalize = false, TextSize = 20, Size = UDim2.fromScale(0, 1), AutomaticSize = Enum.AutomaticSize.X, FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = ui3})
        ui.new("UISizeConstraint", {MaxSize = Vector2.new(620, 44), Parent = ui3})
        label.TextTruncate = Enum.TextTruncate.AtEnd
        local icon = SkinArt.KeyIcon(22, nil, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Parent = ui3})
        icon.Visible = false

        return {text = "", count = 1, expire = 0, token = 0, holder = ui2, inner = ui3, bar = bar, label = label, icon = icon}
    end

    local function release(target)
        --[[
          name: release
          line: 118
          upvalues:
            v27 (copy, index: 1)
            v28 (copy, index: 2)
        ]]
        if const index = table.find(v27, target) then
            table.remove(v27, index)
        end

        target.holder.Parent = nil
        table.insert(v28, target)
    end

    local function dismiss(target)
        --[[
          name: dismiss
          line: 127
          upvalues:
            ui (copy, index: 1)
            v27 (copy, index: 2)
            v28 (copy, index: 3)
        ]]
        target.token += 1
        local token = target.token
        ui.FadeOut(target.inner, TweenInfo.new(0.2))

        task.delay(
            0.22,
            function()
                --[[
                  line: 131
                  upvalues:
                    target (copy, index: 1)
                    token (copy, index: 2)
                    v27 (copy, index: 3)
                    v28 (copy, index: 4)
                ]]
                if target.token == token then
                    local target2 = target

                    if const index = table.find(v27, target2) then
                        table.remove(v27, index)
                    end

                    target2.holder.Parent = nil
                    table.insert(v28, target2)
                end
            end
        )
    end

    local timestamp = -math.huge

    local function toast(a46, key, a48)
        --[[
          name: toast
          line: 139
          upvalues:
            v10 (copy, index: 1)
            a3 (copy, index: 2)
            place (copy, index: 3)
            v27 (copy, index: 4)
            ui (copy, index: 5)
            dismiss (copy, index: 6)
            v28 (copy, index: 7)
            newRow (copy, index: 8)
            count (ref,  index: 9)
            parent (copy, index: 10)
            timestamp (ref,  index: 11)
            v2 (copy, index: 12)
        ]]
        if type(a46) ~= "string" or a46 == "" then
            return
        end

        local v49 = if key and v10[key] then key else "info"
        local text = a3.Loc.T(a46)
        place()

        for _, v52 in v27 do
            if v52.text == text then
                v52.count += 1
                v52.label.Text = text .. "  ×" .. v52.count
                v52.expire = os.clock() + 3.5
                ui.Bump(v52.label, 0.08)

                return
            end
        end

        if 3 <= #v27 then
            dismiss(v27[1])
            table.remove(v27, 1)
        end

        local v53 = table.remove(v28) or newRow()
        v53.token += 1
        local token = v53.token
        count += 1
        v53.text = text
        v53.count = 1
        local v55 = os.clock()
        local v56 = v49 ~= "error" and 3.5 or 3
        v53.expire = v55 + v56
        v53.label.Text = text
        v53.bar.BackgroundColor3 = v10[v49]
        v53.icon.Visible = v49 == "keys"
        local label = v53.label
        v55 = UDim2.fromOffset
        local v58 = v49 ~= "keys" and 0 or 30
        label.Position = v55(v58, 0)
        v53.holder.LayoutOrder = count
        v53.holder.Parent = parent
        table.insert(v27, v53)
        ui.Enter(v53.inner, Vector2.new(0, -12), 0, UDim2.new())

        if a48 ~= true and 1 <= os.clock() - timestamp then
            timestamp = os.clock()
            a3.Sounds.Play(v2[v49])
        end

        task.spawn(
            function()
                --[[
                  line: 179
                  upvalues:
                    v53 (copy, index: 1)
                    token (copy, index: 2)
                    dismiss (copy, index: 3)
                ]]
                while v53.token == token do
                    local timestamp = os.clock()

                    if not (timestamp < v53.expire) then
                        break
                    end

                    task.wait(0.25)
                end

                if v53.token == token then
                    dismiss(v53)
                end
            end
        )
    end

    a3.Toast = toast
    state.Notify:Connect(toast)
end

return v1