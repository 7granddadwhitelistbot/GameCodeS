local collectionService = game:GetService("CollectionService")
local players = game:GetService("Players")
local SeasonTop = require(script.Parent.Parent.SeasonTop)
local v4 = {}
local v5 = {Wins = "MOST WINS", Kills = "MOST ELIMINATIONS", Level = "HIGHEST LEVEL", Trophies = "TOP TROPHIES", Season = "SEASON TOP 100"}
local color3 = Color3.fromRGB(255, 214, 110)

function v4.Init(a7)
    --[[
      name: Init
      line: 21
      upvalues:
        players (copy, index: 1)
        v5 (copy, index: 2)
        color3 (copy, index: 3)
        SeasonTop (copy, index: 4)
        collectionService (copy, index: 5)
    ]]
    local ui = a7.UI
    local theme = a7.Theme
    local state = a7.State
    local _ = a7.Portraits
    local colors = theme.Colors
    local fonts = theme.Fonts
    local textColor3 = Color3.fromRGB(228, 232, 240)
    local v15 = {Color3.fromRGB(214, 164, 60), Color3.fromRGB(160, 168, 180), Color3.fromRGB(176, 108, 62)}
    local localPlayer = players.LocalPlayer
    local parent = ui.new("ScreenGui", {Name = "TR_Leaderboards", ResetOnSpawn = false, Parent = a7.PlayerGui})

    local function seasonal(a19)
        --[[
          name: seasonal
          line: 33
          upvalues:
            state (copy, index: 1)
        ]]
        return a19 == "Season"
            or a19 == "Trophies"
                and type(state.Leaderboards) == "table"
                and type(state.Leaderboards.Season) == "table"
    end

    local v20 = {}

    local function build(instance: Instance)
        --[[
          name: build
          line: 38
          upvalues:
            ui (copy, index: 1)
            parent (copy, index: 2)
            v5 (copy, index: 3)
            fonts (copy, index: 4)
            colors (copy, index: 5)
            v15 (copy, index: 6)
            textColor3 (copy, index: 7)
            color3 (copy, index: 8)
            state (copy, index: 9)
            a7 (copy, index: 10)
        ]]
        local text = tostring((instance:GetAttribute("Stat") or "Wins"))
        local face = instance:GetAttribute("Face")
        local v25 = Enum.NormalId.Front

        if type(face) == "string" then
            pcall(
                function()
                    --[[
                      line: 43
                      upvalues:
                        v25 (ref,  index: 1)
                        face (copy, index: 2)
                    ]]
                    v25 = Enum.NormalId[face]
                end
            )
        end

        local v26, v27 = false, false
        local ui2 = ui.new("SurfaceGui", {LightInfluence = 0, MaxDistance = 220, ResetOnSpawn = false, Name = "Board_" .. text, Adornee = instance, Face = v25, SizingMode = Enum.SurfaceGuiSizingMode.FixedSize, CanvasSize = Vector2.new(800, 1000), ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = parent})
        local v29 = instance.Size.X
        local v30 = instance.Size.Y
        local left = Enum.NormalId.Left

        if v25 == left then
            v27 = true
        else
            local right = Enum.NormalId.Right

            if v25 ~= right then
                local top = Enum.NormalId.Top

                if v25 == top then
                    v26 = true
                else
                    local bottom = Enum.NormalId.Bottom

                    if v25 == bottom then
                        v26 = true
                    end
                end
            else
                v27 = true
            end
        end

        if v26 then
            v30 = instance.Size.Z
        end

        if v27 then
            v29 = instance.Size.Z
        end

        if 0 < v29 and 0 < v30 then
            ui2.CanvasSize = Vector2.new(800, (math.floor(800 * v30 / v29)))
        end

        local textSize = math.clamp(math.floor((((ui2.CanvasSize.Y * 0.94) * 0.85) * 0.18) * 0.42), 14, 72)
        local parent2 = ui.new("Frame", {BackgroundTransparency = 0.05, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(14, 15, 20), Parent = ui2})
        ui.new("UIPadding", {PaddingTop = UDim.new(0.03, 0), PaddingBottom = UDim.new(0.03, 0), PaddingLeft = UDim.new(0.04, 0), PaddingRight = UDim.new(0.04, 0), Parent = parent2})
        local newUi = ui.new
        local v38 = {TextScaled = true, Size = UDim2.fromScale(1, 0.11)}
        local text2 = v5[text] or string.upper(text)
        v38.Text = text2
        v38.FontFace = fonts.Display
        v38.TextColor3 = Color3.fromRGB(96, 172, 255)
        v38.Parent = parent2
        local ui3 = newUi("TextLabel", v38)
        ui.TextStroke(colors.Void, 3, 0).Parent = ui3
        ui.new("Frame", {Position = UDim2.fromScale(0, 0.125), Size = UDim2.new(1, 0, 0, 4), BackgroundColor3 = Color3.fromRGB(40, 110, 200), Parent = parent2})
        local v41 = text == "Trophies" or text == "Season"
        local newUi2 = ui.new
        local v43 = {Position = UDim2.fromScale(0, 0.15)}
        local udim2FromScale = UDim2.fromScale
        local v45 = v41 and 0.71 or 0.85
        v43.Size = udim2FromScale(1, v45)
        v43[1] = (ui.new("UIListLayout", {Padding = UDim.new(0.02, 0), SortOrder = Enum.SortOrder.LayoutOrder}))
        v43.Parent = parent2
        local parent3 = newUi2("Frame", v43)
        local rows = {}

        for layoutOrder = 1, 5 do
            local textColor32
            local newUi3 = ui.new
            local v51 = {Size = UDim2.fromScale(1, 0.18), BackgroundColor3 = if layoutOrder % 2 == 1 then Color3.fromRGB(30, 33, 42) else Color3.fromRGB(24, 26, 34)}
            v51.LayoutOrder = layoutOrder
            v51[1] = (ui.Corner(UDim.new(0.18, 0)))
            v51.Parent = parent3
            local ui4 = newUi3("Frame", v51)
            local stroke = ui.new("UIStroke", {Thickness = 4, Enabled = false, Color = colors.Ally, Parent = ui4})
            local newUi4 = ui.new
            local v55 = {Position = UDim2.fromScale(0.01, 0), Size = UDim2.fromScale(0.1, 1), Text = "#" .. layoutOrder, FontFace = fonts.Display, TextSize = textSize}
            textColor32 = if const color32 = v15[layoutOrder] then color32 else textColor3
            v55.TextColor3 = textColor32
            v55.Parent = ui4
            local rank = newUi4("TextLabel", v55)
            local ui5 = ui.new("ImageLabel", {Position = UDim2.fromScale(0.12, 0.08), Size = UDim2.fromScale(0.1, 0.84), BackgroundColor3 = Color3.fromRGB(44, 48, 60), ScaleType = Enum.ScaleType.Crop, (ui.Corner(UDim.new(0.2, 0))), Parent = ui4})
            ui.new("UIAspectRatioConstraint", {AspectRatio = 1, Parent = ui5})
            rows[layoutOrder] = {
                frame = ui4,
                rank = rank,
                img = ui5,
                name = ui.new("TextLabel", {AutoLocalize = false, Text = "—", Position = UDim2.fromScale(0.25, 0), Size = UDim2.fromScale(0.5, 1), FontFace = fonts.Heavy, TextSize = textSize, TextColor3 = textColor3, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui4}),
                value = ui.new("TextLabel", {Text = "", AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(0.98, 0), Size = UDim2.fromScale(0.22, 1), FontFace = fonts.Display, TextSize = textSize, TextColor3 = Color3.fromRGB(96, 172, 255), TextXAlignment = Enum.TextXAlignment.Right, Parent = ui4}),
                stroke = stroke
            }
        end

        local footer = nil
        local footerValue = nil

        if v41 then
            local newUi5 = ui.new
            local v62 = ui.Corner(UDim.new(0.2, 0))
            local newUi6 = ui.new
            local parent4 = newUi5("Frame", {Name = "You", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.fromScale(1, 0.115), BackgroundColor3 = Color3.fromRGB(36, 30, 18), v62, (newUi6("UIStroke", {Thickness = 3, Transparency = 0.35, Color = color3})), Parent = parent2})
            footer = ui.new("TextLabel", {Text = "", Position = UDim2.fromScale(0.03, 0), Size = UDim2.fromScale(0.62, 1), FontFace = fonts.Heavy, TextSize = math.floor(textSize * 0.82), TextColor3 = textColor3, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent4})
            footerValue = ui.new("TextLabel", {Text = "VIEW ALL", AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(0.97, 0), Size = UDim2.fromScale(0.34, 1), FontFace = fonts.Display, TextSize = math.floor(textSize * 0.82), TextColor3 = color3, TextXAlignment = Enum.TextXAlignment.Right, Parent = parent4})
            local newUi7 = ui.new
            local v66 = {Name = "Open", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 5, Size = UDim2.fromScale(1, 1), Parent = parent4}

            newUi7("TextButton", v66).Activated:Connect(
                function()
                    --[[
                      line: 204
                      upvalues:
                        state (copy, index: 1)
                        text (copy, index: 2)
                        a7 (copy, index: 3)
                    ]]
                    if not state.InMatch() then
                        local text2 = text

                        if text2 == "Season"
                            or text2 == "Trophies"
                                and type(state.Leaderboards) == "table"
                                and type(state.Leaderboards.Season) == "table"
                        then
                            a7.Sounds.Play("Click")
                            a7.PendingRankTab = "top"
                            a7.MenuManager.Open("Ranks")
                        end
                    end
                end
            )
        end

        return {sg = ui2, part = instance, rows = rows, stat = text, title = ui3, footer = footer, footerValue = footerValue}
    end

    local function fillFooter(a69)
        --[[
          name: fillFooter
          line: 216
          upvalues:
            state (copy, index: 1)
            SeasonTop (copy, index: 2)
            localPlayer (copy, index: 3)
            ui (copy, index: 4)
        ]]
        local footer = a69.footer
        if not footer then
            return
        end

        local stat = a69.stat
        local visible = stat == "Season"
            or stat == "Trophies"
                and type(state.Leaderboards) == "table"
                and type(state.Leaderboards.Season) == "table"
        footer.Parent.Visible = visible

        if not visible then
            return
        end

        local v73 = SeasonTop.Peek()
        local v74, v75 = SeasonTop.PlaceOf(v73, localPlayer.UserId)

        if v74 and v75 then
            footer.Text = string.format("YOU  #%d  ·  %s", v74, ui.FormatNumber(tonumber(v75.value) or 0))
            return
        end

        if v73 and type(v73.list) == "table" then
            if 100 <= #v73.list then
                local number = tonumber(v73.list[100].value) or 0
                local number2 = tonumber(state.Get("Trophies")) or 0
                footer.Text = string.format("YOU  ·  %s TO #100", ui.FormatNumber((math.max(1, (number - number2) + 1))))

                return
            end
        end

        footer.Text = "WIN RANKED TO GET ON IT"
    end

    local function fill(a79)
        --[[
          name: fill
          line: 239
          upvalues:
            state (copy, index: 1)
            v5 (copy, index: 2)
            color3 (copy, index: 3)
            fillFooter (copy, index: 4)
            ui (copy, index: 5)
            localPlayer (copy, index: 6)
        ]]
        local leaderboards = state.Leaderboards
        local stat = a79.stat
        local v82 = (stat == "Season"
            or stat == "Trophies"
                and type(state.Leaderboards) == "table"
                and type(state.Leaderboards.Season) == "table")
            and "Season"
            or a79.stat
        local title = a79.title
        local text = v5[v82] or string.upper(v82)
        title.Text = text
        a79.title.TextColor3 = if v82 == "Season" then color3 else Color3.fromRGB(96, 172, 255)
        fillFooter(a79)
        local leaderboard = type(leaderboards) == "table" and leaderboards[v82] or nil

        for v86, row in a79.rows do
            local v88 = type(leaderboard) == "table" and leaderboard[v86] or nil

            if type(v88) == "table" then
                local image
                local scaleType
                row.name.Text = tostring((v88.name or "?"))
                row.value.Text = ui.FormatCompact((tonumber(v88.value) or 0))
                local number = tonumber(v88.userId) or 0
                local img = row.img

                if not (0 < number) then
                    image = ""
                else
                    image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=60&h=60", number)
                end

                img.Image = image
                local img2 = row.img

                if not (0 < (tonumber(v88.userId) or 0)) then
                    scaleType = Enum.ScaleType.Fit
                else
                    scaleType = Enum.ScaleType.Crop
                end

                img2.ScaleType = scaleType
                local stroke = row.stroke
                local number2 = tonumber(v88.userId)
                stroke.Enabled = number2 == localPlayer.UserId
                row.name.TextTransparency = 0
            else
                row.name.Text = "—"
                row.value.Text = ""
                row.img.Image = ""
                row.stroke.Enabled = false
                row.name.TextTransparency = 0.5
            end
        end
    end

    for _, leaderboardBoard in collectionService:GetTagged("LeaderboardBoard") do
        if leaderboardBoard:IsA("BasePart") and not v20[leaderboardBoard] then
            local v98 = build(leaderboardBoard)
            v20[leaderboardBoard] = v98
            fill(v98)
        end
    end

    collectionService:GetInstanceAddedSignal("LeaderboardBoard"):Connect(
        function(leaderboardBoard: Instance)
            --[[
              name: add
              line: 267
              upvalues:
                v20 (copy, index: 1)
                build (copy, index: 2)
                fill (copy, index: 3)
            ]]
            if not leaderboardBoard:IsA("BasePart") or v20[leaderboardBoard] then
                return
            end

            local v100 = build(leaderboardBoard)
            v20[leaderboardBoard] = v100
            fill(v100)
        end
    )

    collectionService:GetInstanceRemovedSignal("LeaderboardBoard"):Connect(
        function(leaderboardBoard: Instance)
            --[[
              name: remove
              line: 275
              upvalues:
                v20 (copy, index: 1)
            ]]
            if const v102 = v20[leaderboardBoard] then
                v20[leaderboardBoard] = nil
                v102.sg:Destroy()
            end
        end
    )

    state.LeaderboardsChanged:Connect(
        function()
            --[[
              line: 287
              upvalues:
                v20 (copy, index: 1)
                fill (copy, index: 2)
            ]]
            for _, v104 in v20 do
                fill(v104)
            end
        end
    )

    SeasonTop.Changed:Connect(
        function()
            --[[
              line: 292
              upvalues:
                v20 (copy, index: 1)
                fillFooter (copy, index: 2)
            ]]
            for _, v106 in v20 do
                fillFooter(v106)
            end
        end
    )

    task.spawn(
        function()
            --[[
              line: 298
              upvalues:
                v20 (copy, index: 1)
                state (copy, index: 2)
                SeasonTop (copy, index: 3)
            ]]
            while true do
                local v107 = false

                for _, v109 in v20 do
                    if v109.footer then
                        local stat = v109.stat

                        if stat ~= "Season"
                            and (stat ~= "Trophies"
                                or type(state.Leaderboards) ~= "table"
                                or type(state.Leaderboards.Season) ~= "table")
                        then
                            continue
                        end

                        v107 = true
                    end
                end

                if v107 and not state.InMatch() then
                    SeasonTop.Get(55)
                end

                task.wait(60)
            end
        end
    )
end

return v4