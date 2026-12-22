local v1 = {}
local v2 = {{code = "c", title = "CHEATING", sub = "Aimbot, speed, flying or other hacks", glyph = "flag", color = Color3.fromRGB(245, 64, 72)}, {code = "e", title = "EXPLOITING", sub = "Abusing bugs or glitches", glyph = "flag", color = Color3.fromRGB(255, 176, 40)}, {code = "g", title = "TEAMING / GRIEFING", sub = "Helping the enemy, throwing or going AFK", glyph = "flag", color = Color3.fromRGB(150, 120, 255)}}
local v3 = {sent = {"Report sent. Thanks for keeping Tribes fair.", "success"}, dup = {"You already reported this player in this match.", "info"}, slow = {"Too many reports. Try again later.", "warning"}}

function v1.Init(a4)
    --[[
      name: Init
      line: 26
      upvalues:
        v3 (copy, index: 1)
        v2 (copy, index: 2)
    ]]
    local ui = a4.UI
    local theme = a4.Theme
    local state = a4.State
    local portraits = a4.Portraits
    local colors = theme.Colors
    local fonts = theme.Fonts
    local menuManager = a4.MenuManager
    local udim2FromOffset = UDim2.fromOffset
    local v13 = nil
    local v14 = {}
    local v15 = nil
    local v16 = false

    local function close()
        --[[
          name: close
          line: 37
          upvalues:
            menuManager (copy, index: 1)
        ]]
        menuManager.Close("Report")
    end

    local function send(a19)
        --[[
          name: send
          line: 41
          upvalues:
            v15 (ref,  index: 1)
            v16 (ref,  index: 2)
            menuManager (copy, index: 3)
            a4 (copy, index: 4)
            v3 (copy, index: 5)
        ]]
        local v20 = v15

        if v16 or not v20 then
            return
        end

        v16 = true
        v15 = nil
        menuManager.Close("Report")

        task.spawn(
            function()
                --[[
                  line: 49
                  upvalues:
                    a4 (copy, index: 1)
                    v20 (copy, index: 2)
                    a19 (copy, index: 3)
                    v16 (ref,  index: 4)
                    v3 (copy, index: 5)
                ]]
                local v21, v22, v23 = a4.Remotes.Invoke("ReportAction", "Report", v20.id, a19)
                v16 = false
                local v24 = if v21 then v3[tostring(v23)] else nil

                if v21 and v22 == true then
                    v24 = v3.sent
                end

                if v24 then
                    a4.Toast(v24[1], v24[2])
                    return
                end

                a4.Toast("Couldn't send the report. Try again.", "error")
            end
        )
    end

    local function reasonRow(a26: number, a27)
        --[[
          name: reasonRow
          line: 64
          upvalues:
            ui (copy, index: 1)
            udim2FromOffset (copy, index: 2)
            colors (copy, index: 3)
            v13 (ref,  index: 4)
            fonts (copy, index: 5)
            v15 (ref,  index: 6)
            v16 (ref,  index: 7)
            menuManager (copy, index: 8)
            a4 (copy, index: 9)
            v3 (copy, index: 10)
        ]]
        local v28 = (a26 - 1) * 86 + 108
        local parent = ui.new("TextButton", {Name = "Reason_" .. a27.code, Text = "", AutoButtonColor = false, Position = udim2FromOffset(0, v28), Size = UDim2.new(1, 0, 0, 76), BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.1, Selectable = true, (ui.Corner(14)), Parent = v13.Content})
        local v30 = ui.Stroke(a27.color, 1.5, 0.75)
        v30.Parent = parent
        ui.new("Frame", {Name = "Bar", Position = udim2FromOffset(0, 14), Size = UDim2.new(0, 4, 1, -28), BackgroundColor3 = a27.color, (ui.Corner(2)), Parent = parent})
        local parent2 = ui.new("Frame", {Name = "Icon", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 18, 0.5, 0), Size = udim2FromOffset(44, 44), BackgroundColor3 = a27.color, BackgroundTransparency = 0.8, (ui.Corner(UDim.new(0.5, 0))), Parent = parent})
        ui.Glyph(a27.glyph, 22, a27.color, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent2})
        ui.new("TextLabel", {Name = "Title", TextSize = 21, BackgroundTransparency = 1, Text = a27.title, FontFace = fonts.Heavy, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Position = udim2FromOffset(76, 13), Size = UDim2.new(1, -120, 0, 26), Parent = parent})
        ui.new("TextLabel", {Name = "Sub", TextSize = 15, BackgroundTransparency = 1, Text = a27.sub, FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = udim2FromOffset(76, 41), Size = UDim2.new(1, -120, 0, 20), Parent = parent})
        ui.Icon("chevRight", 18, colors.TextMuted, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -18, 0.5, 0), Parent = parent})

        parent.MouseEnter:Connect(
            function()
                --[[
                  line: 86
                  upvalues:
                    parent (copy, index: 1)
                    colors (copy, index: 2)
                    v30 (copy, index: 3)
                ]]
                parent.BackgroundColor3 = colors.Raised
                v30.Transparency = 0.35
            end
        )

        parent.MouseLeave:Connect(
            function()
                --[[
                  line: 90
                  upvalues:
                    parent (copy, index: 1)
                    colors (copy, index: 2)
                    v30 (copy, index: 3)
                ]]
                parent.BackgroundColor3 = colors.PanelHi
                v30.Transparency = 0.75
            end
        )

        parent.Activated:Connect(
            function()
                --[[
                  line: 94
                  upvalues:
                    a27 (copy, index: 1)
                    v15 (ref,  index: 2)
                    v16 (ref,  index: 3)
                    menuManager (copy, index: 4)
                    a4 (copy, index: 5)
                    v3 (copy, index: 6)
                ]]
                local code = a27.code
                local v33 = v15

                if not v16 and v33 then
                    v16 = true
                    v15 = nil
                    menuManager.Close("Report")

                    task.spawn(
                        function()
                            --[[
                              line: 49
                              upvalues:
                                a4 (copy, index: 1)
                                v33 (copy, index: 2)
                                code (copy, index: 3)
                                v16 (ref,  index: 4)
                                v3 (copy, index: 5)
                            ]]
                            local v34, v35, v36 = a4.Remotes.Invoke("ReportAction", "Report", v33.id, code)
                            v16 = false
                            local v37 = if v34 then v3[tostring(v36)] else nil

                            if v34 and v35 == true then
                                v37 = v3.sent
                            end

                            if v37 then
                                a4.Toast(v37[1], v37[2])
                                return
                            end

                            a4.Toast("Couldn't send the report. Try again.", "error")
                        end
                    )
                end
            end
        )

        return parent
    end

    local function build()
        --[[
          name: build
          line: 100
          upvalues:
            v2 (copy, index: 1)
            v13 (ref,  index: 2)
            ui (copy, index: 3)
            udim2FromOffset (copy, index: 4)
            a4 (copy, index: 5)
            close (copy, index: 6)
            colors (copy, index: 7)
            v14 (copy, index: 8)
            theme (copy, index: 9)
            fonts (copy, index: 10)
            reasonRow (copy, index: 11)
        ]]
        local v39 = ((#v2 * 86) + 198) + 64 + 18
        v13 = ui.Window({Name = "Report", Title = "REPORT PLAYER", Subtitle = "Why are you reporting them?", HeaderHeight = 76, Size = udim2FromOffset(520, v39), Parent = a4.Canvas.Menus, OnCloseRequested = close})
        ui.SelectionRing(v13.Root)
        local content = v13.Content
        local parent = ui.new("Frame", {Name = "Who", Size = UDim2.new(1, 0, 0, 92), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.5, (ui.Corner(14)), Parent = content})
        v14.img = ui.new("ImageLabel", {Name = "Portrait", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0), Size = udim2FromOffset(64, 64), BackgroundColor3 = colors.Raised, ScaleType = Enum.ScaleType.Crop, (ui.Corner(theme.Radius.Pill)), Parent = parent})
        v14.name = ui.new("TextLabel", {Name = "Name", AutoLocalize = false, Text = "", TextSize = 28, BackgroundTransparency = 1, FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = udim2FromOffset(94, 16), Size = UDim2.new(1, -108, 0, 32), Parent = parent})
        v14.note = ui.new("TextLabel", {Name = "Note", Text = "Moderators review reports in live matches.", TextSize = 14, BackgroundTransparency = 1, FontFace = fonts.SemiBold, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = udim2FromOffset(94, 52), Size = UDim2.new(1, -108, 0, 18), Parent = parent})
        v14.rows = {}

        for v42, v43 in v2 do
            v14.rows[v43.code] = reasonRow(v42, v43)
        end

        v14.cancel = ui.Button({Name = "Cancel", Text = "CANCEL", TextSize = 19, Style = "Dark", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 0), Size = udim2FromOffset(220, 54), Parent = content})
        v14.cancel.Activated:Connect(close)
    end

    local function paint()
        --[[
          name: paint
          line: 160
          upvalues:
            v15 (ref,  index: 1)
            v13 (ref,  index: 2)
            v14 (copy, index: 3)
            state (copy, index: 4)
            portraits (copy, index: 5)
        ]]
        local v45 = v15

        if not v45 or not v13 then
            return
        end

        v14.name.Text = v45.name

        if const member = state.FindMember(v45.id) then
            portraits.Apply(v14.img, member, 150)
            return
        end

        v14.img.Image = ""
    end

    menuManager.Register(
        "Report",
        {
            open = (function(a47)
                --[[
                  name: open
                  line: 175
                  upvalues:
                    v15 (ref,  index: 1)
                    v13 (ref,  index: 2)
                    build (copy, index: 3)
                    v14 (copy, index: 4)
                    state (copy, index: 5)
                    portraits (copy, index: 6)
                ]]
                if type(a47) ~= "table" or type(a47.id) ~= "string" then
                    return
                end

                v15 = {id = a47.id, name = tostring((a47.name or ""))}

                if not v13 then
                    build()
                end

                local v48 = v15

                if v48 and v13 then
                    v14.name.Text = v48.name

                    if const member = state.FindMember(v48.id) then
                        portraits.Apply(v14.img, member, 150)
                    else
                        v14.img.Image = ""
                    end
                end

                v13:Open()
            end),
            close = (function(a50)
                --[[
                  name: close
                  line: 186
                  upvalues:
                    v13 (ref, index: 1)
                ]]
                if v13 then
                    v13:Close(a50)
                end
            end),
            select = (function()
                --[[
                  name: select
                  line: 191
                  upvalues:
                    v14 (copy, index: 1)
                ]]
                if v14.rows then
                    return v14.rows.c
                end

                return nil
            end)
        }
    )

    a4.Debug.report = function(a51)
        --[[
          line: 196
          upvalues:
            v15 (ref,  index: 1)
            v16 (ref,  index: 2)
            menuManager (copy, index: 3)
            a4 (copy, index: 4)
            v3 (copy, index: 5)
            v14 (copy, index: 6)
        ]]
        local text

        if type(a51) == "string" and v15 then
            local v53 = v15

            if not v16 and v53 then
                v16 = true
                v15 = nil
                menuManager.Close("Report")

                task.spawn(
                    function()
                        --[[
                          line: 49
                          upvalues:
                            a4 (copy, index: 1)
                            v53 (copy, index: 2)
                            a51 (copy, index: 3)
                            v16 (ref,  index: 4)
                            v3 (copy, index: 5)
                        ]]
                        local v54, v55, v56 = a4.Remotes.Invoke("ReportAction", "Report", v53.id, a51)
                        v16 = false
                        local v57 = if v54 then v3[tostring(v56)] else nil

                        if v54 and v55 == true then
                            v57 = v3.sent
                        end

                        if v57 then
                            a4.Toast(v57[1], v57[2])
                            return
                        end

                        a4.Toast("Couldn't send the report. Try again.", "error")
                    end
                )
            end
        end

        local v58 = {open = menuManager.IsOpen("Report")}

        if v14.name then
            text = v14.name.Text
        else
            text = false
        end

        v58.name = text

        return v58
    end
end

return v1