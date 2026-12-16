local players = game:GetService("Players")
local userInputService = game:GetService("UserInputService")
local workspace = game:GetService("Workspace")

return {
    Init = (function(a4)
        --[[
          name: Init
          line: 35
          upvalues:
            players (copy, index: 1)
            userInputService (copy, index: 2)
            workspace (copy, index: 3)
        ]]
        local ui = a4.UI
        local theme = a4.Theme
        local state = a4.State
        local colors = theme.Colors
        local fonts = theme.Fonts
        local localPlayer = players.LocalPlayer
        local state2 = {enabled = false, party = false, max = 3, canInvite = false, role = "Hub", serverNow = 0, invites = {}, outgoing = {}}
        local timestamp = os.clock()
        local ui2 = ui.new("Frame", {Name = "PartyHud", Size = UDim2.fromScale(1, 1), Parent = a4.Canvas.HUD})
        local parent = ui.new("Frame", {Name = "PartyPop", ZIndex = 10, Size = UDim2.fromScale(1, 1), Parent = a4.Canvas.HUD})
        local v15 = {}

        local function headshot(userId, a18)
            --[[
              name: headshot
              line: 50
              upvalues:
                v15 (copy, index: 1)
                players (copy, index: 2)
            ]]
            if const image = v15[userId] then
                a18.Image = image
                return
            end

            a18.Image = ""

            task.spawn(
                function()
                    --[[
                      line: 57
                      upvalues:
                        players (copy, index: 1)
                        userId (copy, index: 2)
                        v15 (copy, index: 3)
                        a18 (copy, index: 4)
                    ]]
                    local success, image = pcall(
                        function()
                            --[[
                              line: 58
                              upvalues:
                                players (copy, index: 1)
                                userId (copy, index: 2)
                            ]]
                            return players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
                        end
                    )

                    if success and type(image) == "string" then
                        v15[userId] = image

                        if a18.Parent then
                            a18.Image = image
                        end
                    end
                end
            )
        end

        local function action(...)
            --[[
              name: action
              line: 70
              upvalues:
                a4 (copy, index: 1)
            ]]
            local v23, v24, v25 = a4.Remotes.Invoke("PartyAction", ...)
            if not v23 then
                a4.Toast("Server unavailable", "error")
                return false
            end

            if v24 == true then
                return true
            end

            if v25 then
                a4.Toast(tostring(v25), "error")
            end

            return false
        end

        local function isLeader()
            --[[
              name: isLeader
              line: 85
              upvalues:
                state2 (ref,  index: 1)
                localPlayer (copy, index: 2)
            ]]
            return state2.party ~= false and state2.party.leaderId == localPlayer.UserId
        end

        local function members()
            --[[
              name: members
              line: 89
              upvalues:
                state2 (ref,  index: 1)
                localPlayer (copy, index: 2)
            ]]
            if state2.party == false then
                return {{present = true, userId = localPlayer.UserId, name = localPlayer.DisplayName, username = localPlayer.Name}}
            end

            local values = table.clone(state2.party.members)

            table.sort(
                values,
                function(left, right)
                    --[[
                      line: 94
                      upvalues:
                        state2 (ref, index: 1)
                    ]]
                    local v31 = left.userId == state2.party.leaderId
                    local v32 = right.userId == state2.party.leaderId

                    if v31 ~= v32 then
                        return v31
                    end

                    return false
                end
            )

            return values
        end

        local function crown(parent, textSize: number)
            --[[
              name: crown
              line: 106
              upvalues:
                ui (copy, index: 1)
            ]]
            return ui.new("TextLabel", {Name = "Crown", Text = "👑", TextScaled = false, Rotation = -30, ZIndex = 5, Size = UDim2.fromOffset(textSize, textSize), TextSize = textSize, Parent = parent})
        end

        local ui3 = ui.new("Frame", {Name = "PartyRow", AnchorPoint = Vector2.new(1, 1), Size = UDim2.fromOffset(188, 108), Parent = ui2})
        local parent2 = ui.new("TextLabel", {Name = "Caption", Text = "PARTY", TextSize = 14, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -2, 0, 0), Size = UDim2.fromOffset(320, 16), FontFace = fonts.Heavy, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Right, Parent = ui3})
        ui.TextStroke(colors.Void, 1.5, 0.35).Parent = parent2
        local parent3 = ui.new("Frame", {Name = "Seats", Position = UDim2.fromOffset(0, 32), Size = UDim2.new(1, 0, 0, 76), (ui.List(Enum.FillDirection.Horizontal, 10, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Top)), Parent = ui3})
        local v39 = {}

        local function makeSeat(layoutOrder: number)
            --[[
              name: makeSeat
              line: 151
              upvalues:
                ui (copy, index: 1)
                parent3 (copy, index: 2)
                colors (copy, index: 3)
                theme (copy, index: 4)
                fonts (copy, index: 5)
                crown (copy, index: 6)
            ]]
            local ui2 = ui.new("TextButton", {Text = "", Name = "Seat" .. layoutOrder, Size = UDim2.fromOffset(56, 76), LayoutOrder = layoutOrder, Parent = parent3})
            local parent = ui.new("Frame", {Name = "Circle", Size = UDim2.fromOffset(56, 56), BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.15, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
            local ring = ui.Stroke(colors.Stroke, 2, 0.75)
            ring.Parent = parent
            local img = ui.new("ImageLabel", {Name = "Headshot", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = "", (ui.Corner(theme.Radius.Pill)), Parent = parent})
            local plus = ui.Icon("plus", 22, colors.TextDim, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent})
            local ui3 = ui.new("TextLabel", {Name = "Name", AutoLocalize = false, Text = "", TextSize = 13, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 59), Size = UDim2.fromOffset(76, 16), FontFace = fonts.Bold, TextColor3 = colors.Text, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui2})
            ui.TextStroke(colors.Void, 1.5, 0.3).Parent = ui3
            local crown2 = crown(ui2, 28)
            crown2.AnchorPoint = Vector2.new(0.5, 0.5)
            crown2.Position = UDim2.new(0.13, 0, 0.12, 0)
            crown2.Visible = false

            return {userId = nil, btn = ui2, ring = ring, img = img, plus = plus, name = ui3, crown = crown2}
        end

        v39[1] = makeSeat(1)
        v39[2] = makeSeat(2)
        v39[3] = makeSeat(3)
        local SettingsStore = require(script.Parent.Parent:WaitForChild("SettingsStore"))
        local MatchPrefs = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("MatchPrefs"))
        local Ranks = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Ranks"))
        local parent4 = ui.new("Frame", {Name = "PremiumPill", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = colors.Panel, BackgroundTransparency = 0.1, Visible = false, ui.Corner(theme.Radius.Pill), ui.Padding(0, 12, 0, 5), (ui.List(Enum.FillDirection.Horizontal, 7, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)), Parent = ui3})
        local v53 = ui.Stroke(colors.Gold, 1.5, 0.15)
        v53.Parent = parent4
        local ui4 = ui.new("ImageLabel", {Name = "Robux", BackgroundTransparency = 1, Image = "rbxasset://textures/ui/common/robux@3x.png", LayoutOrder = 1, Size = UDim2.fromOffset(18, 18), ImageColor3 = colors.Gold, ScaleType = Enum.ScaleType.Fit, Parent = parent4})
        local parent5 = ui.new("Frame", {Name = "Alert", Size = UDim2.fromOffset(18, 18), BackgroundColor3 = colors.Danger, LayoutOrder = 1, Visible = false, (ui.Corner(18)), Parent = parent4})
        local backgroundColor3 = Color3.fromRGB(255, 255, 255)
        ui.new("Frame", {Name = "Bar", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 4), Size = UDim2.fromOffset(3, 7), BackgroundColor3 = backgroundColor3, (ui.Corner(2)), Parent = parent5})
        ui.new("Frame", {Name = "Dot", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 12), Size = UDim2.fromOffset(3, 3), BackgroundColor3 = backgroundColor3, (ui.Corner(2)), Parent = parent5})
        local ui5 = ui.new("TextLabel", {Name = "Text", BackgroundTransparency = 1, Text = "PREMIUM ONLY QUEUE", TextSize = 13, LayoutOrder = 2, Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, FontFace = fonts.Heavy, TextColor3 = colors.Gold, Parent = parent4})
        local v58 = {}
        local v59 = {}

        local function paintPremium()
            --[[
              name: paintPremium
              line: 281
              upvalues:
                members (copy, index: 1)
                SettingsStore (copy, index: 2)
                v58 (copy, index: 3)
                localPlayer (copy, index: 4)
                players (copy, index: 5)
                v59 (ref,  index: 6)
                MatchPrefs (copy, index: 7)
                state2 (ref,  index: 8)
                Ranks (copy, index: 9)
                parent4 (copy, index: 10)
                ui5 (copy, index: 11)
                colors (copy, index: 12)
                v53 (copy, index: 13)
                ui4 (copy, index: 14)
                parent5 (copy, index: 15)
                parent2 (copy, index: 16)
                parent3 (copy, index: 17)
                ui3 (copy, index: 18)
                v39 (copy, index: 19)
            ]]
            local number
            local number2
            local v63 = members()
            local v64 = 0.5 < SettingsStore.Get("mmPremium")
            local v65 = true
            local v66 = {}
            table.clear(v58)

            for _, v68 in v63 do
                local player = if v68.userId == localPlayer.UserId then localPlayer else players:GetPlayerByUserId(v68.userId)
                local v70 = if player == nil then v59[v68.userId] else nil

                if not player or player == localPlayer or player:GetAttribute(MatchPrefs.PREMIUM_WANT_ATTR) ~= true then
                    if v70 == "want" then
                        v64 = true
                    end
                else
                    v64 = true
                end

                local v71 = if player then player:GetAttribute(MatchPrefs.PREMIUM_ATTR) == true else v70 ~= nil
                if not v71 then
                    v65 = false

                    if player ~= localPlayer and v68.present then
                        table.insert(v66, v68)
                        v58[v68.userId] = true
                    end
                end
            end

            local v72 = 0.5 < SettingsStore.Get("mmPremium")
                and localPlayer:GetAttribute(MatchPrefs.PREMIUM_ATTR) == true
            local v73 = v64 and v65
            local v74 = v72 and not v65 and 0 < #v66

            if state2.party == false or type(state2.party) ~= "table" then
                number = 0
            else
                number = tonumber(state2.party.spread) or 0
            end

            if state2.party == false or type(state2.party) ~= "table" then
                number2 = 0
            else
                number2 = tonumber(state2.party.low) or 0
            end

            local v75 = Ranks.PartyUnranked(number, number2)
            local v76 = not v75 and Ranks.PARTY_CUT_FROM <= number and not v73 and not v74
            parent4.Visible = v73 or v74 or v75 or v76

            if v75 then
                ui5.Text = string.format("RANK GAP %d+: UNRANKED ONLY", Ranks.PartyGapLimit(number2))
                ui5.TextColor3 = colors.Danger
                v53.Color = colors.Danger
                ui4.Visible = false
                parent5.BackgroundColor3 = colors.Danger
                parent5.Visible = true
            elseif v76 then
                ui5.Text = "RANK GAP: FEWER TROPHIES FOR LOWER RANKS"
                ui5.TextColor3 = colors.Gold
                v53.Color = colors.Gold
                ui4.Visible = false
                parent5.BackgroundColor3 = colors.Gold
                parent5.Visible = true
            elseif v73 then
                ui5.Text = "PREMIUM ONLY QUEUE"
                ui5.TextColor3 = colors.Gold
                v53.Color = colors.Gold
                ui4.Visible = true
                parent5.Visible = false
            elseif v74 then
                ui5.Text = if #v66 == 1 then string.format("PREMIUM ONLY QUEUE OFF: %s ISN'T PREMIUM", string.upper(v66[1].name
                    or "A MEMBER")) else string.format("PREMIUM ONLY QUEUE OFF: %d MEMBERS AREN'T PREMIUM", #v66)
                ui5.TextColor3 = colors.Danger
                v53.Color = colors.Danger
                ui4.Visible = false
                parent5.BackgroundColor3 = colors.Danger
                parent5.Visible = true
            end

            local v77 = parent4.Visible and 34 or 0
            parent2.Position = UDim2.new(1, -2, 0, v77)
            parent3.Position = UDim2.fromOffset(0, v77 + 32)
            ui3.Size = UDim2.fromOffset(188, v77 + 108)

            for v78, v79 in v39 do
                if const v80 = v63[v78] then
                    local v81
                    local v82 = v74 and v58[v80.userId] == true
                    local ring = v79.ring

                    if v82 then
                        v81 = colors.Danger
                    else
                        v81 = if v80.userId == localPlayer.UserId then colors.Accent else colors.Stroke
                    end

                    ring.Color = v81
                    v79.ring.Transparency = v82 and 0 or v80.userId ~= localPlayer.UserId and 0.6 or 0.1
                end
            end
        end

        SettingsStore.Changed:Connect(
            function(a84)
                --[[
                  line: 360
                  upvalues:
                    paintPremium (copy, index: 1)
                ]]
                if a84 == "mmPremium" then
                    paintPremium()
                end
            end
        )

        localPlayer:GetAttributeChangedSignal(MatchPrefs.PREMIUM_ATTR):Connect(paintPremium)
        local v85 = nil

        local function closePop()
            --[[
              name: closePop
              line: 369
              upvalues:
                v85 (ref,  index: 1)
                a4 (copy, index: 2)
            ]]
            if v85 then
                v85:Destroy()
                v85 = nil
                a4.MenuManager.PopFocus("PartyPop")
            end
        end

        local function popDefault()
            --[[
              name: popDefault
              line: 377
              upvalues:
                v85 (ref, index: 1)
            ]]
            local descendant, descendant2
            local v90 = v85
            if not v90 then
                return nil
            end

            descendant, descendant2 = nil, nil

            for _, descendant3 in v90:GetDescendants() do
                if descendant3:IsA("GuiButton") then
                    if not descendant3.Visible then
                        continue
                    end

                    if not descendant3.Selectable then
                        continue
                    end

                    if descendant3.Name == "Close" then
                        descendant2 = descendant3
                    elseif not descendant or descendant3.AbsolutePosition.Y < descendant.AbsolutePosition.Y then
                        descendant = descendant3
                    end
                end
            end

            return descendant or descendant2
        end

        local function popPanel(name: string, vector2: Vector2)
            --[[
              name: popPanel
              line: 396
              upvalues:
                v85 (ref,  index: 1)
                a4 (copy, index: 2)
                ui (copy, index: 3)
                parent (copy, index: 4)
            ]]
            if v85 then
                v85:Destroy()
                v85 = nil
                a4.MenuManager.PopFocus("PartyPop")
            end

            local v96 = ui.Panel({BackgroundTransparency = 0.04, StrokeTransparency = 0.8, ZIndex = 20, Name = name, Size = UDim2.fromOffset(vector2.X, vector2.Y), Parent = parent})
            ui.DropShadow(v96, 12, 5, 0.4)
            v85 = v96

            return v96
        end

        local function popTitle(parent, text: string)
            --[[
              name: popTitle
              line: 411
              upvalues:
                ui (copy, index: 1)
                fonts (copy, index: 2)
                colors (copy, index: 3)
                closePop (copy, index: 4)
            ]]
            local ui2 = ui.new("TextLabel", {Name = "Title", TextSize = 22, ZIndex = 21, Position = UDim2.fromOffset(16, 12), Size = UDim2.new(1, -70, 0, 26), Text = text, FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent})
            ui.IconButton({Name = "Close", IconName = "cross", ZIndex = 22, Size = UDim2.fromOffset(38, 38), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Parent = parent, OnClick = closePop})

            return ui2
        end

        local function placePop(a102)
            --[[
              name: placePop
              line: 438
              upvalues:
                ui3 (copy, index: 1)
                a4 (copy, index: 2)
                ui (copy, index: 3)
                popDefault (copy, index: 4)
                v85 (ref,  index: 5)
            ]]
            local absolutePosition = ui3.AbsolutePosition
            local hud = a4.Canvas.HUD
            local v105 = math.max(ui.Scale, 0.01)
            local absolutePosition2 = hud.AbsolutePosition
            local v107 = (absolutePosition.X - absolutePosition2.X) / v105
            local v108 = v107 + ui3.AbsoluteSize.X / v105
            local v109 = (absolutePosition.Y - absolutePosition2.Y) / v105

            if ui.Compact then
                a102.AnchorPoint = Vector2.new(1, 0)
                a102.Position = UDim2.fromOffset(v107 - 12, (math.max(ui.TopInset(), v109 - 60)))
            else
                a102.AnchorPoint = Vector2.new(1, 1)
                a102.Position = UDim2.fromOffset(v108, v109 + 24)
            end

            ui.Enter(a102, Vector2.new(0, 10))

            a4.MenuManager.PushFocus(
                "PartyPop",
                popDefault,
                function()
                    --[[
                      line: 454
                      upvalues:
                        v85 (ref,  index: 1)
                        a4 (copy, index: 2)
                    ]]
                    if v85 then
                        v85:Destroy()
                        v85 = nil
                        a4.MenuManager.PopFocus("PartyPop")
                    end

                    return true
                end
            )
        end

        local v110 = nil

        local function inviteStatus(userId)
            --[[
              name: inviteStatus
              line: 463
              upvalues:
                state2 (ref,  index: 1)
                state (copy, index: 2)
            ]]
            if state2.party ~= false then
                for _, member in state2.party.members do
                    if member.userId == userId then
                        return "IN PARTY", false
                    end
                end
            end

            local v115 = state2.outgoing[tostring(userId)]

            if type(v115) == "number" then
                local v116 = math.max(0, (math.ceil(v115 - state.Now())))

                if 0 < v116 then
                    return string.format("INVITED 0:%02d", v116), false
                end
            end

            if not state2.canInvite then
                return "INVITE", false
            end

            return "INVITE", true
        end

        local v117 = {}
        local timestamp2 = 0
        local refreshInviteList = nil
        local v120 = {}
        local v121 = {}

        local function isFriend(userId)
            --[[
              name: isFriend
              line: 493
              upvalues:
                v120 (copy, index: 1)
                v121 (copy, index: 2)
                localPlayer (copy, index: 3)
                refreshInviteList (ref,  index: 4)
            ]]
            local v124 = v120[userId]
            if v124 ~= nil then
                return v124
            end

            if not v121[userId] then
                v121[userId] = true

                task.spawn(
                    function()
                        --[[
                          line: 500
                          upvalues:
                            localPlayer (copy, index: 1)
                            userId (copy, index: 2)
                            v120 (copy, index: 3)
                            v121 (copy, index: 4)
                            refreshInviteList (ref,  index: 5)
                        ]]
                        local success, isFriendsWith = pcall(
                            function()
                                --[[
                                  line: 501
                                  upvalues:
                                    localPlayer (copy, index: 1)
                                    userId (copy, index: 2)
                                ]]
                                return localPlayer:IsFriendsWith(userId)
                            end
                        )
                        v120[userId] = success and (isFriendsWith == true)
                        v121[userId] = nil

                        if v120[userId] then
                            refreshInviteList()
                        end
                    end
                )
            end

            return false
        end

        local function makeRow(userId, text, text2, layoutOrder)
            --[[
              name: makeRow
              line: 514
              upvalues:
                ui (copy, index: 1)
                colors (copy, index: 2)
                theme (copy, index: 3)
                v110 (ref,  index: 4)
                v15 (copy, index: 5)
                players (copy, index: 6)
                fonts (copy, index: 7)
                action (copy, index: 8)
                a4 (copy, index: 9)
            ]]
            local ui2 = ui.new("Frame", {Name = "P" .. userId, Size = UDim2.new(1, -8, 0, 54), BackgroundColor3 = colors.PanelHi, BackgroundTransparency = 0.35, LayoutOrder = layoutOrder, ZIndex = 21, (ui.Corner(theme.Radius.Medium)), Parent = v110.list})
            local ui3 = ui.new("ImageLabel", {Position = UDim2.fromOffset(8, 7), Size = UDim2.fromOffset(40, 40), BackgroundColor3 = colors.Panel, ZIndex = 22, (ui.Corner(theme.Radius.Pill)), Parent = ui2})

            if const image = v15[userId] then
                ui3.Image = image
            else
                ui3.Image = ""

                task.spawn(
                    function()
                        --[[
                          line: 57
                          upvalues:
                            players (copy, index: 1)
                            userId (copy, index: 2)
                            v15 (copy, index: 3)
                            ui3 (copy, index: 4)
                        ]]
                        local success, image = pcall(
                            function()
                                --[[
                                  line: 58
                                  upvalues:
                                    players (copy, index: 1)
                                    userId (copy, index: 2)
                                ]]
                                return players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
                            end
                        )

                        if success and type(image) == "string" then
                            v15[userId] = image

                            if ui3.Parent then
                                ui3.Image = image
                            end
                        end
                    end
                )
            end

            local stroke = ui.Stroke(colors.Success, 1.5, 0.15)
            stroke.Enabled = false
            stroke.Parent = ui2
            local tag = ui.new("TextLabel", {Name = "FriendTag", Position = UDim2.fromOffset(58, 29), Size = UDim2.fromOffset(54, 17), Text = "FRIEND", FontFace = fonts.Heavy, TextSize = 11, TextColor3 = colors.TextDark, BackgroundColor3 = colors.Success, BackgroundTransparency = 0, Visible = false, ZIndex = 22, (ui.Corner(theme.Radius.Pill)), Parent = ui2})
            ui.new("TextLabel", {AutoLocalize = false, TextSize = 17, ZIndex = 22, Position = UDim2.fromOffset(58, 7), Size = UDim2.new(1, -196, 0, 22), Text = text, FontFace = fonts.Heavy, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = ui2})
            local newUi = ui.new
            local v140 = {TextSize = 13, ZIndex = 22, Position = UDim2.fromOffset(58, 28), Size = UDim2.new(1, -196, 0, 18), Text = text2}
            local autoLocalize = string.sub(text2, 1, 1) ~= "@"
            v140.AutoLocalize = autoLocalize
            v140.FontFace = fonts.Medium
            v140.TextColor3 = colors.TextMuted
            v140.TextXAlignment = Enum.TextXAlignment.Left
            v140.TextTruncate = Enum.TextTruncate.AtEnd
            v140.Parent = ui2
            local sub = newUi("TextLabel", v140)

            local button = ui.Button(
                {
                    Name = "Invite",
                    Text = "INVITE",
                    TextSize = 15,
                    Style = "Primary",
                    ZIndex = 22,
                    Size = UDim2.fromOffset(122, 40),
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -8, 0.5, 0),
                    Parent = ui2,
                    OnClick = (function()
                        --[[
                          name: OnClick
                          line: 589
                          upvalues:
                            action (copy, index: 1)
                            userId (copy, index: 2)
                            a4 (copy, index: 3)
                            text (copy, index: 4)
                        ]]
                        if action("Invite", userId) then
                            a4.Toast(`Invite sent to {text}`, "success")
                        end
                    end)
                }
            )

            button.Instance.ZIndex = 22

            for _, descendant in button.Instance:GetDescendants() do
                if descendant:IsA("GuiObject") then
                    descendant.ZIndex = 23
                end
            end

            return {friend = false, frame = ui2, button = button, stroke = stroke, tag = tag, sub = sub}
        end

        local function paintFriend(row, a148)
            --[[
              name: paintFriend
              line: 604
              upvalues:
                colors (copy, index: 1)
            ]]
            if row.friend == a148 then
                return
            end

            row.friend = a148
            row.stroke.Enabled = a148
            row.tag.Visible = a148
            local sub = row.sub
            local v150 = UDim2.fromOffset
            local v151 = a148 and 118 or 58
            sub.Position = v150(v151, 28)
            local sub2 = row.sub
            v150 = UDim2.new
            local v153 = a148 and -256 or -196
            sub2.Size = v150(1, v153, 0, 18)
            row.frame.BackgroundColor3 = if a148 then colors.PanelHi:Lerp(colors.Success, 0.14) else colors.PanelHi
        end

        local function paintButton(a155, text, enabled)
            --[[
              name: paintButton
              line: 616
            ]]
            a155.button:SetText(text)
            a155.button:SetEnabled(enabled)
            local button = a155.button
            local style = text == "INVITE" and enabled and "Primary" or "Dark"
            button:SetStyle(style)
        end

        refreshInviteList = function()
            --[[
              name: refreshInviteList
              line: 622
              upvalues:
                v110 (ref,  index: 1)
                players (copy, index: 2)
                localPlayer (copy, index: 3)
                makeRow (copy, index: 4)
                v120 (copy, index: 5)
                v121 (copy, index: 6)
                refreshInviteList (ref,  index: 7)
                paintFriend (copy, index: 8)
                inviteStatus (copy, index: 9)
                v117 (ref,  index: 10)
            ]]
            if not v110 or not v110.frame.Parent then
                v110 = nil
                return
            end

            local v160
            local v161 = {}
            local count = 0

            for _, player in players:GetPlayers() do
                if player ~= localPlayer then
                    local row
                    v161[player.UserId] = true
                    count += 1

                    if const row2 = v110.rows[player.UserId] then
                        row = row2
                    else
                        row = makeRow(player.UserId, player.DisplayName, "@" .. player.Name, count)
                        v110.rows[player.UserId] = row
                    end

                    local userId = player.UserId
                    local v168 = v120[userId]
                    if v168 == nil then
                        if not v121[userId] then
                            v121[userId] = true

                            task.spawn(
                                function()
                                    --[[
                                      line: 500
                                      upvalues:
                                        localPlayer (copy, index: 1)
                                        userId (copy, index: 2)
                                        v120 (copy, index: 3)
                                        v121 (copy, index: 4)
                                        refreshInviteList (ref,  index: 5)
                                    ]]
                                    local success, isFriendsWith = pcall(
                                        function()
                                            --[[
                                              line: 501
                                              upvalues:
                                                localPlayer (copy, index: 1)
                                                userId (copy, index: 2)
                                            ]]
                                            return localPlayer:IsFriendsWith(userId)
                                        end
                                    )
                                    v120[userId] = success and (isFriendsWith == true)
                                    v121[userId] = nil

                                    if v120[userId] then
                                        refreshInviteList()
                                    end
                                end
                            )
                        end

                        v168 = false
                    end

                    local frame = row.frame
                    local v172 = v168 and 0 or 600
                    frame.LayoutOrder = v172 + count
                    paintFriend(row, v168)
                    local text, enabled = inviteStatus(player.UserId)
                    row.button:SetText(text)
                    row.button:SetEnabled(enabled)
                    local button = row.button
                    local style = text == "INVITE" and enabled and "Primary" or "Dark"
                    button:SetStyle(style)
                end
            end

            for v177, v178 in v117 do
                if not v161[v178.userId] then
                    local row

                    if players:GetPlayerByUserId(v178.userId) then
                        continue
                    end

                    v161[v178.userId] = true

                    if const row3 = v110.rows[v178.userId] then
                        row = row3
                    else
                        local userId = v178.userId
                        local name = v178.name or "Friend"
                        local text = v178.where ~= "lobby" and "In a match" or "Another lobby"
                        row = makeRow(userId, name, text, v177 + 300)
                        v110.rows[v178.userId] = row
                    end

                    paintFriend(row, true)

                    if v178.where == "lobby" then
                        local text, enabled = inviteStatus(v178.userId)
                        row.button:SetText(text)
                        row.button:SetEnabled(enabled)
                        local button = row.button
                        local style = text == "INVITE" and enabled and "Primary" or "Dark"
                        button:SetStyle(style)
                    else
                        row.button:SetText("IN A MATCH")
                        row.button:SetEnabled(false)
                        row.button:SetStyle("Dark")
                    end
                end
            end

            local v188 = 0
            v160 = v188

            for rowKey, row in v110.rows do
                if v161[rowKey] then
                    v160 += 1
                else
                    row.frame:Destroy()
                    v110.rows[rowKey] = nil
                end
            end

            local empty = v110.empty
            local visible = v160 == 0
            empty.Visible = visible
        end

        local function fetchFriends()
            --[[
              name: fetchFriends
              line: 674
              upvalues:
                timestamp2 (ref,  index: 1)
                a4 (copy, index: 2)
                v117 (ref,  index: 3)
                refreshInviteList (ref,  index: 4)
            ]]
            if os.clock() - timestamp2 < 12 then
                return
            end

            timestamp2 = os.clock()

            task.spawn(
                function()
                    --[[
                      line: 679
                      upvalues:
                        a4 (copy, index: 1)
                        v117 (ref,  index: 2)
                        refreshInviteList (ref,  index: 3)
                    ]]
                    local v194, v195, _, v197 = a4.Remotes.Invoke("PartyAction", "Friends")

                    if v194 and v195 == true and type(v197) == "table" then
                        v117 = v197
                        refreshInviteList()
                    end
                end
            )
        end

        local function openInviteList()
            --[[
              name: openInviteList
              line: 688
              upvalues:
                v110 (ref,  index: 1)
                v85 (ref,  index: 2)
                a4 (copy, index: 3)
                popPanel (copy, index: 4)
                popTitle (copy, index: 5)
                ui (copy, index: 6)
                fonts (copy, index: 7)
                colors (copy, index: 8)
                refreshInviteList (ref,  index: 9)
                fetchFriends (copy, index: 10)
                placePop (copy, index: 11)
            ]]
            if not v110 or not v110.frame.Parent then
                local v199 = popPanel("InviteList", Vector2.new(360, 360))
                popTitle(v199, "INVITE TO PARTY")
                v110 = {
                    frame = v199,
                    list = ui.new("ScrollingFrame", {Name = "List", Position = UDim2.fromOffset(8, 54), Size = UDim2.new(1, -16, 1, -62), ScrollBarThickness = 4, ZIndex = 21, (ui.List(Enum.FillDirection.Vertical, 6, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Top)), Parent = v199}),
                    rows = {},
                    empty = ui.new("TextLabel", {Name = "Empty", Text = "Nobody else is in this lobby yet. Friends playing Tribes elsewhere show up here too.", TextWrapped = true, TextSize = 15, ZIndex = 21, Visible = false, Position = UDim2.fromOffset(16, 70), Size = UDim2.new(1, -32, 0, 60), FontFace = fonts.SemiBold, TextColor3 = colors.TextDim, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = v199})
                }
                refreshInviteList()
                fetchFriends()
                placePop(v199)

                return
            end

            if v85 then
                v85:Destroy()
                v85 = nil
                a4.MenuManager.PopFocus("PartyPop")
            end

            v110 = nil
        end

        local function openSeatMenu(seatMenu)
            --[[
              name: openSeatMenu
              line: 727
              upvalues:
                localPlayer (copy, index: 1)
                state2 (ref,  index: 2)
                action (copy, index: 3)
                popPanel (copy, index: 4)
                popTitle (copy, index: 5)
                ui (copy, index: 6)
                fonts (copy, index: 7)
                colors (copy, index: 8)
                v85 (ref,  index: 9)
                a4 (copy, index: 10)
                placePop (copy, index: 11)
            ]]
            local v202 = seatMenu.userId == localPlayer.UserId
            local v203 = {}

            if v202 and state2.party ~= false then
                table.insert(
                    v203,
                    {
                        text = "LEAVE PARTY",
                        style = "Danger",
                        fn = (function()
                            --[[
                              name: fn
                              line: 731
                              upvalues:
                                action (copy, index: 1)
                            ]]
                            action("Leave")
                        end)
                    }
                )
            elseif not v202 then
                local v204 = state2.party ~= false and state2.party.leaderId == localPlayer.UserId

                if v204 and seatMenu.present then
                    table.insert(
                        v203,
                        {
                            text = "MAKE LEADER",
                            style = "Dark",
                            fn = (function()
                                --[[
                                  name: fn
                                  line: 735
                                  upvalues:
                                    action (copy, index: 1)
                                    seatMenu (copy, index: 2)
                                ]]
                                action("Promote", seatMenu.userId)
                            end)
                        }
                    )
                    table.insert(
                        v203,
                        {
                            text = "REMOVE",
                            style = "Danger",
                            fn = (function()
                                --[[
                                  name: fn
                                  line: 738
                                  upvalues:
                                    action (copy, index: 1)
                                    seatMenu (copy, index: 2)
                                ]]
                                action("Kick", seatMenu.userId)
                            end)
                        }
                    )
                end
            end

            local v205 = #v203 * 52 + 62
            local v206 = #v203 ~= 0 and 0 or 30
            local y = v205 + v206
            local parent = popPanel("SeatMenu", Vector2.new(260, y))
            popTitle(parent, string.upper(seatMenu.name or "Player"))

            if #v203 == 0 then
                local newUi = ui.new
                local v210 = {TextSize = 15, ZIndex = 21, Position = UDim2.fromOffset(16, 50), Size = UDim2.new(1, -32, 0, 30)}
                local userId = seatMenu.userId
                local leaderId = state2.party and state2.party.leaderId
                v210.Text = (userId ~= leaderId and (seatMenu.present and "In your party" or "Joining..."))
                    or "Party leader"
                v210.FontFace = fonts.SemiBold
                v210.TextColor3 = colors.TextDim
                v210.TextXAlignment = Enum.TextXAlignment.Left
                v210.Parent = parent
                newUi("TextLabel", v210)
            end

            for v213, v214 in v203 do
                local v215 = ui.Button(
                    {
                        TextSize = 17,
                        Name = "Item" .. v213,
                        Text = v214.text,
                        Style = v214.style,
                        Size = UDim2.new(1, -24, 0, 44),
                        Position = UDim2.fromOffset(12, ((v213 - 1) * 52) + 50),
                        Parent = parent,
                        OnClick = (function()
                            --[[
                              name: OnClick
                              line: 767
                              upvalues:
                                v85 (ref,  index: 1)
                                a4 (copy, index: 2)
                                v214 (copy, index: 3)
                            ]]
                            if v85 then
                                v85:Destroy()
                                v85 = nil
                                a4.MenuManager.PopFocus("PartyPop")
                            end

                            v214.fn()
                        end)
                    }
                )

                for _, descendant in v215.Instance:GetDescendants() do
                    if descendant:IsA("GuiObject") then
                        descendant.ZIndex = 23
                    end
                end

                v215.Instance.ZIndex = 22
            end

            placePop(parent)
        end

        local function render()
            --[[
              name: render
              line: 783
              upvalues:
                members (copy, index: 1)
                state2 (ref,  index: 2)
                v39 (copy, index: 3)
                v15 (copy, index: 4)
                players (copy, index: 5)
                localPlayer (copy, index: 6)
                a4 (copy, index: 7)
                colors (copy, index: 8)
                parent2 (copy, index: 9)
                v110 (ref,  index: 10)
                refreshInviteList (ref,  index: 11)
                paintPremium (copy, index: 12)
            ]]
            local v219 = members()
            local max = state2.max or 3

            for v221, v222 in v39 do
                local v223 = v219[v221]
                v222.btn.Visible = v221 <= max

                if v223 then
                    v222.userId = v223.userId
                    local userId = v223.userId
                    local img = v222.img

                    if const image = v15[userId] then
                        img.Image = image
                    else
                        img.Image = ""

                        task.spawn(
                            function()
                                --[[
                                  line: 57
                                  upvalues:
                                    players (copy, index: 1)
                                    userId (copy, index: 2)
                                    v15 (copy, index: 3)
                                    img (copy, index: 4)
                                ]]
                                local success, image = pcall(
                                    function()
                                        --[[
                                          line: 58
                                          upvalues:
                                            players (copy, index: 1)
                                            userId (copy, index: 2)
                                        ]]
                                        return players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
                                    end
                                )

                                if success and type(image) == "string" then
                                    v15[userId] = image

                                    if img.Parent then
                                        img.Image = image
                                    end
                                end
                            end
                        )
                    end

                    v222.img.Visible = true
                    v222.img.ImageTransparency = v223.present and 0 or 0.55
                    v222.plus.Visible = false
                    v222.name.Text = if v223.userId == localPlayer.UserId then a4.Loc.T("YOU") else string.upper((v223.name
                        or ""))
                    v222.name.TextColor3 = if v223.present then colors.Text else colors.TextMuted
                    v222.ring.Color = if v223.userId == localPlayer.UserId then colors.Accent else colors.Stroke
                    v222.ring.Transparency = v223.userId ~= localPlayer.UserId and 0.6 or 0.1
                    v222.crown.Visible = state2.party ~= false and v223.userId == state2.party.leaderId
                else
                    v222.userId = nil
                    v222.img.Visible = false
                    local plus = v222.plus
                    plus.Visible = state2.canInvite == true
                    v222.name.Text = state2.canInvite and "INVITE" or ""
                    v222.name.TextColor3 = colors.TextMuted
                    v222.ring.Color = colors.TextMuted
                    v222.ring.Transparency = 0.55
                    v222.crown.Visible = false
                end
            end

            if state2.party == false then
                parent2.Text = "PARTY"
            else
                local v230 = state2.party ~= false and state2.party.leaderId == localPlayer.UserId
                parent2.Text = if v230 then string.format("PARTY  %d/%d", #v219, max) else string.format("PARTY  %d/%d  ·  LEADER STARTS", #v219, max)
            end

            if v110 then
                refreshInviteList()
            end

            paintPremium()
        end

        for v231, v232 in v39 do
            v232.btn.Activated:Connect(
                function()
                    --[[
                      line: 823
                      upvalues:
                        a4 (copy, index: 1)
                        members (copy, index: 2)
                        v231 (copy, index: 3)
                        v85 (ref,  index: 4)
                        openSeatMenu (copy, index: 5)
                        state2 (ref,  index: 6)
                        openInviteList (copy, index: 7)
                    ]]
                    a4.Sounds.Play("Click")

                    if const seatMenu = members()[v231] then
                        if not v85 or v85.Name ~= "SeatMenu" then
                            openSeatMenu(seatMenu)
                            return
                        end

                        if v85 then
                            v85:Destroy()
                            v85 = nil
                            a4.MenuManager.PopFocus("PartyPop")
                        end
                    elseif state2.canInvite then
                        openInviteList()
                    else
                        a4.Toast("Only the party leader can invite", "info")
                    end
                end
            )
        end

        local parent6 = ui.new("Frame", {Name = "PartyInvites", AnchorPoint = Vector2.new(0.5, 1), Size = UDim2.fromOffset(460, 0), AutomaticSize = Enum.AutomaticSize.Y, (ui.List(Enum.FillDirection.Vertical, 8, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Bottom)), Parent = a4.Canvas.Overlay})
        local v235 = {}
        local v236 = {}

        local function dismiss(key)
            --[[
              name: dismiss
              line: 855
              upvalues:
                v235 (copy, index: 1)
                v236 (copy, index: 2)
            ]]
            if const v239 = v235[key] then
                v236[key] = v239.expiresAt or 0
                v239.frame:Destroy()
                v235[key] = nil
            end
        end

        local function renderInvites()
            --[[
              name: renderInvites
              line: 863
              upvalues:
                state2 (ref,  index: 1)
                v236 (copy, index: 2)
                v235 (copy, index: 3)
                ui (copy, index: 4)
                colors (copy, index: 5)
                parent6 (copy, index: 6)
                theme (copy, index: 7)
                v15 (copy, index: 8)
                players (copy, index: 9)
                fonts (copy, index: 10)
                a4 (copy, index: 11)
            ]]
            local v241 = {}
            local v242 = state2.invites or {}

            for _, v244 in v242 do
                if type(v244) == "table" then
                    if type(v244.fromUserId) == "number" and v236[v244.fromUserId] ~= v244.expiresAt then
                        v241[v244.fromUserId] = v244
                    end
                end
            end

            for v245, v246 in v235 do
                if not v241[v245] then
                    v246.frame:Destroy()
                    v235[v245] = nil
                end
            end

            for userId, v248 in v241 do
                local v249, v250

                if const v251 = v235[userId] then
                    v250, v249 = v248, v251
                else
                    local text
                    local v253 = ui.Panel({BackgroundTransparency = 0.04, StrokeTransparency = 0.35, StrokeThickness = 2, Name = "Invite" .. userId, Size = UDim2.fromOffset(460, 92), StrokeColor = colors.Accent, Parent = parent6})
                    local ui2 = ui.new("ImageLabel", {Position = UDim2.fromOffset(14, 14), Size = UDim2.fromOffset(60, 60), BackgroundColor3 = colors.PanelHi, (ui.Corner(theme.Radius.Pill)), Parent = v253})

                    if const image = v15[userId] then
                        ui2.Image = image
                    else
                        ui2.Image = ""

                        task.spawn(
                            function()
                                --[[
                                  line: 57
                                  upvalues:
                                    players (copy, index: 1)
                                    userId (copy, index: 2)
                                    v15 (copy, index: 3)
                                    ui2 (copy, index: 4)
                                ]]
                                local success, image = pcall(
                                    function()
                                        --[[
                                          line: 58
                                          upvalues:
                                            players (copy, index: 1)
                                            userId (copy, index: 2)
                                        ]]
                                        return players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
                                    end
                                )

                                if success and type(image) == "string" then
                                    v15[userId] = image

                                    if ui2.Parent then
                                        ui2.Image = image
                                    end
                                end
                            end
                        )
                    end

                    ui.new("TextLabel", {TextSize = 21, Position = UDim2.fromOffset(86, 16), Size = UDim2.new(1, -250, 0, 26), Text = v248.fromName
                        or "Someone", FontFace = fonts.Display, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = v253})
                    local newUi = ui.new
                    local v259 = {TextSize = 15, Position = UDim2.fromOffset(86, 44), Size = UDim2.new(1, -272, 0, 20), TextTruncate = Enum.TextTruncate.AtEnd}

                    if v248.remote then
                        text = "invite from another lobby"
                    else
                        text = "invited you to their party"
                    end

                    v259.Text = text
                    v259.FontFace = fonts.SemiBold
                    v259.TextColor3 = colors.TextDim
                    v259.TextXAlignment = Enum.TextXAlignment.Left
                    v259.Parent = v253
                    newUi("TextLabel", v259)
                    local v260 = ui.Button({Name = "Accept", Text = "ACCEPT", TextSize = 18, Style = "Success", Size = UDim2.fromOffset(112, 50), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -66, 0.5, -2), Parent = v253})
                    local v261 = ui.IconButton({Name = "Decline", IconName = "cross", Size = UDim2.fromOffset(46, 46), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, -2), Parent = v253})
                    ui.PadCap(Enum.KeyCode.DPadRight, {Height = 22, ZIndex = 5, Position = UDim2.fromOffset(-8, -10), Parent = v260.Instance})
                    local bar = ui.new("Frame", {Name = "Timer", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 14, 1, -6), Size = UDim2.new(1, -28, 0, 3), BackgroundColor3 = colors.Accent, (ui.Corner(theme.Radius.Pill)), Parent = v253})

                    v260.Activated:Connect(
                        function()
                            --[[
                              line: 946
                              upvalues:
                                a4 (copy, index: 1)
                                userId (copy, index: 2)
                                v235 (copy, index: 3)
                                v236 (copy, index: 4)
                            ]]
                            local v263, v264, v265 = a4.Remotes.Invoke("PartyAction", "Respond", userId, true)

                            if v263 and v264 == true then
                                a4.Sounds.Play("Select")
                                return
                            end

                            local toast = a4.Toast
                            local v267 = not v263 and "Server unavailable" or tostring((v265 or "That invite is gone"))
                            toast(v267, "error")

                            if v263 then
                                local userId2 = userId

                                if const v269 = v235[userId2] then
                                    v236[userId2] = v269.expiresAt or 0
                                    v269.frame:Destroy()
                                    v235[userId2] = nil
                                end
                            end
                        end
                    )

                    v261.Activated:Connect(
                        function()
                            --[[
                              line: 957
                              upvalues:
                                userId (copy, index: 1)
                                v235 (copy, index: 2)
                                v236 (copy, index: 3)
                                a4 (copy, index: 4)
                            ]]
                            local userId2 = userId

                            if const v271 = v235[userId2] then
                                v236[userId2] = v271.expiresAt or 0
                                v271.frame:Destroy()
                                v235[userId2] = nil
                            end

                            task.spawn(a4.Remotes.Invoke, "PartyAction", "Respond", userId, false)
                        end
                    )

                    ui.Enter(v253, Vector2.new(0, 16))
                    a4.Sounds.Play("Notify")
                    v249 = {frame = v253, bar = bar, expiresAt = v248.expiresAt, accept = v260.Instance, at = os.clock()}
                    v235[userId] = v249
                    v250 = v248
                end

                v249.expiresAt = v250.expiresAt
            end
        end

        local v272 = {}

        local function openPlayerCard(playerCard, vector2: Vector2)
            --[[
              name: openPlayerCard
              line: 973
              upvalues:
                popPanel (copy, index: 1)
                ui (copy, index: 2)
                colors (copy, index: 3)
                theme (copy, index: 4)
                v15 (copy, index: 5)
                players (copy, index: 6)
                fonts (copy, index: 7)
                closePop (copy, index: 8)
                inviteStatus (copy, index: 9)
                v85 (ref,  index: 10)
                a4 (copy, index: 11)
                action (copy, index: 12)
            ]]
            local text
            local parent = popPanel("PlayerCard", Vector2.new(280, 128))
            local ui2 = ui.new("ImageLabel", {Position = UDim2.fromOffset(14, 14), Size = UDim2.fromOffset(46, 46), BackgroundColor3 = colors.PanelHi, ZIndex = 21, (ui.Corner(theme.Radius.Pill)), Parent = parent})
            local userId = playerCard.UserId

            if const image = v15[userId] then
                ui2.Image = image
            else
                ui2.Image = ""

                task.spawn(
                    function()
                        --[[
                          line: 57
                          upvalues:
                            players (copy, index: 1)
                            userId (copy, index: 2)
                            v15 (copy, index: 3)
                            ui2 (copy, index: 4)
                        ]]
                        local success, image = pcall(
                            function()
                                --[[
                                  line: 58
                                  upvalues:
                                    players (copy, index: 1)
                                    userId (copy, index: 2)
                                ]]
                                return players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
                            end
                        )

                        if success and type(image) == "string" then
                            v15[userId] = image

                            if ui2.Parent then
                                ui2.Image = image
                            end
                        end
                    end
                )
            end

            ui.new("TextLabel", {AutoLocalize = false, TextSize = 18, ZIndex = 21, Position = UDim2.fromOffset(70, 16), Size = UDim2.new(1, -120, 0, 22), Text = playerCard.DisplayName, FontFace = fonts.Heavy, TextColor3 = colors.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent})
            ui.new("TextLabel", {TextSize = 13, ZIndex = 21, Position = UDim2.fromOffset(70, 38), Size = UDim2.new(1, -120, 0, 18), Text = "@" .. playerCard.Name, FontFace = fonts.Medium, TextColor3 = colors.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent})
            ui.IconButton({Name = "Close", IconName = "cross", ZIndex = 22, Size = UDim2.fromOffset(34, 34), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), Parent = parent, OnClick = closePop})
            local v283, enabled = inviteStatus(playerCard.UserId)
            local button = ui.Button
            local v286 = {Name = "Invite", TextSize = 16}

            if v283 ~= "INVITE" then
                text = v283
            else
                text = "INVITE TO PARTY"
            end

            v286.Text = text
            v286.Style = enabled and "Primary" or "Dark"
            v286.Size = UDim2.new(1, -24, 0, 46)
            v286.Position = UDim2.fromOffset(12, 70)
            v286.Parent = parent

            function v286.OnClick()
                --[[
                  name: OnClick
                  line: 1027
                  upvalues:
                    v85 (ref,  index: 1)
                    a4 (copy, index: 2)
                    action (copy, index: 3)
                    playerCard (copy, index: 4)
                ]]
                if v85 then
                    v85:Destroy()
                    v85 = nil
                    a4.MenuManager.PopFocus("PartyPop")
                end

                if action("Invite", playerCard.UserId) then
                    a4.Toast(`Invite sent to {playerCard.DisplayName}`, "success")
                end
            end

            local v287 = button(v286)
            v287:SetEnabled(enabled)

            for _, descendant in v287.Instance:GetDescendants() do
                if descendant:IsA("GuiObject") then
                    descendant.ZIndex = 23
                end
            end

            v287.Instance.ZIndex = 22
            local hud = a4.Canvas.HUD
            local v291 = math.max(ui.Scale, 0.01)
            local absolutePosition = hud.AbsolutePosition
            local v293 = ui.CanvasSize()
            local clampedValue = math.clamp(((vector2.X - absolutePosition.X) / v291) + 16, 8, v293.X - 290)
            local clampedValue2 = math.clamp(((vector2.Y - absolutePosition.Y) / v291) - 60, ui.TopInset() + 8, v293.Y - 140)
            parent.Position = UDim2.fromOffset(clampedValue, clampedValue2)
            ui.Enter(parent, Vector2.new(0, 8))

            task.delay(
                6,
                function()
                    --[[
                      line: 1051
                      upvalues:
                        v85 (ref,  index: 1)
                        parent (copy, index: 2)
                        a4 (copy, index: 3)
                    ]]
                    if v85 == parent and v85 then
                        v85:Destroy()
                        v85 = nil
                        a4.MenuManager.PopFocus("PartyPop")
                    end
                end
            )
        end

        local function lobbyClickable()
            --[[
              name: lobbyClickable
              line: 1058
              upvalues:
                state2 (ref,  index: 1)
                state (copy, index: 2)
                a4 (copy, index: 3)
            ]]
            return state2.enabled == true
                and state2.role == "Hub"
                and not state.InMatch()
                and state.Get("CombatMode") ~= true
                and not a4.MenuManager.IsOpen()
                and not a4.HudHidden
        end

        userInputService.InputBegan:Connect(
            function(input: InputObject, gameProcessedEvent: boolean)
                --[[
                  line: 1063
                  upvalues:
                    v272 (copy, index: 1)
                ]]
                if gameProcessedEvent then
                    return
                end

                local userInputType = input.UserInputType

                if userInputType == Enum.UserInputType.MouseButton1 or userInputType == Enum.UserInputType.Touch then
                    v272[input] = {pos = Vector2.new(input.Position.X, input.Position.Y), t = os.clock()}
                end
            end
        )

        userInputService.InputEnded:Connect(
            function(input: InputObject, gameProcessedEvent: boolean)
                --[[
                  line: 1072
                  upvalues:
                    v272 (copy, index: 1)
                    lobbyClickable (copy, index: 2)
                    workspace (copy, index: 3)
                    localPlayer (copy, index: 4)
                    players (copy, index: 5)
                    a4 (copy, index: 6)
                    openPlayerCard (copy, index: 7)
                    v85 (ref,  index: 8)
                ]]
                local v302 = v272[input]
                v272[input] = nil

                if not v302 or gameProcessedEvent or not lobbyClickable() then
                    return
                end

                local vector2 = Vector2.new(input.Position.X, input.Position.Y)

                if 10 < (vector2 - v302.pos).Magnitude or 0.45 < os.clock() - v302.t then
                    return
                end

                local camera = workspace.CurrentCamera
                if not camera then
                    return
                end

                local ray = camera:ScreenPointToRay(vector2.X, vector2.Y)
                local raycastParams = RaycastParams.new()
                raycastParams.FilterType = Enum.RaycastFilterType.Exclude
                raycastParams.FilterDescendantsInstances = {localPlayer.Character}
                local raycastResult = workspace:Raycast(ray.Origin, ray.Direction * 250, raycastParams)
                local character = raycastResult and raycastResult.Instance:FindFirstAncestorOfClass("Model")

                while character and not character:FindFirstChildOfClass("Humanoid") do
                    if not character.Parent then
                        break
                    end

                    character = character.Parent:FindFirstAncestorOfClass("Model")
                end

                local player = character and players:GetPlayerFromCharacter(character)

                if player and player ~= localPlayer then
                    a4.Sounds.Play("Click")
                    openPlayerCard(player, vector2)

                    return
                end

                if v85 and v85.Name == "PlayerCard" and v85 then
                    v85:Destroy()
                    v85 = nil
                    a4.MenuManager.PopFocus("PartyPop")
                end
            end
        )

        local function layout()
            --[[
              name: layout
              line: 1105
              upvalues:
                ui (copy, index: 1)
                ui3 (copy, index: 2)
                parent6 (copy, index: 3)
            ]]
            local v311 = ui.TopInset()

            if ui.Compact then
                ui3.AnchorPoint = Vector2.new(1, 0)
                ui3.Position = UDim2.new(1, -16, 0, v311 + 160)
                parent6.Position = UDim2.new(0.5, 0, 1, -18)
                parent6.Size = UDim2.fromOffset(420, 0)

                return
            end

            ui3.AnchorPoint = Vector2.new(1, 1)
            ui3.Position = UDim2.new(1, -28, 1, -214)
            parent6.Position = UDim2.new(0.5, 0, 1, -28)
            parent6.Size = UDim2.fromOffset(460, 0)
        end

        layout()
        ui.LayoutChanged:Connect(layout)
        ui.TopInsetChanged:Connect(layout)

        local function refreshVisible()
            --[[
              name: refreshVisible
              line: 1125
              upvalues:
                state2 (ref,  index: 1)
                state (copy, index: 2)
                a4 (copy, index: 3)
                ui2 (copy, index: 4)
                parent (copy, index: 5)
                parent6 (copy, index: 6)
                v85 (ref,  index: 7)
            ]]
            local visible = state2.enabled == true
                and state2.role == "Hub"
                and not state.InMatch()
                and not a4.HudHidden
            ui2.Visible = visible
            parent.Visible = visible
            parent6.Visible = visible

            if not visible and v85 then
                v85:Destroy()
                v85 = nil
                a4.MenuManager.PopFocus("PartyPop")
            end
        end

        local visible = state2.enabled == true
            and state2.role == "Hub"
            and not state.InMatch()
            and not a4.HudHidden
        ui2.Visible = visible
        parent.Visible = visible
        parent6.Visible = visible

        if not visible and v85 then
            v85:Destroy()
            v85 = nil
            a4.MenuManager.PopFocus("PartyPop")
        end

        state.PlayerStateChanged:Connect(refreshVisible)
        a4.HudHiddenChanged:Connect(refreshVisible)
        local changed = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Signal")).new()

        local function apply(a317)
            --[[
              name: apply
              line: 1139
              upvalues:
                state2 (ref,  index: 1)
                timestamp (ref,  index: 2)
                render (copy, index: 3)
                renderInvites (copy, index: 4)
                state (copy, index: 5)
                a4 (copy, index: 6)
                ui2 (copy, index: 7)
                parent (copy, index: 8)
                parent6 (copy, index: 9)
                v85 (ref,  index: 10)
                changed (copy, index: 11)
            ]]
            if type(a317) ~= "table" then
                return
            end

            local v318
            local v319
            state2 = a317
            local v320 = state2

            if type(state2.outgoing) ~= "table" then
                v318 = {}
            else
                v318 = state2.outgoing
            end

            v320.outgoing = v318
            local v321 = state2

            if type(state2.invites) ~= "table" then
                v319 = {}
                v319 = render
            else
                v319, v319 = state2.invites, render
            end

            v321.invites = v319
            timestamp = os.clock()
            v319()
            renderInvites()
            local visible = state2.enabled == true
                and state2.role == "Hub"
                and not state.InMatch()
                and not a4.HudHidden
            ui2.Visible = visible
            parent.Visible = visible
            parent6.Visible = visible

            if not visible and v85 then
                v85:Destroy()
                v85 = nil
                a4.MenuManager.PopFocus("PartyPop")
            end

            changed:Fire()
        end

        a4.Remotes.On("PartyState", apply)
        task.defer(
            function()
                --[[
                  line: 1153
                  upvalues:
                    a4 (copy, index: 1)
                ]]
                a4.Remotes.Invoke("PartyAction", "Get")
            end
        )
        render()

        ui.Every(
            ui2,
            0.2,
            function()
                --[[
                  line: 1159
                  upvalues:
                    paintPremium (copy, index: 1)
                    state (copy, index: 2)
                    v235 (copy, index: 3)
                    v236 (copy, index: 4)
                    v110 (ref,  index: 5)
                    refreshInviteList (ref,  index: 6)
                    fetchFriends (copy, index: 7)
                ]]
                paintPremium()
                local v323 = state.Now()

                for v324, v325 in v235 do
                    local v326 = math.max(0, (v325.expiresAt or v323) - v323)
                    v325.bar.Size = UDim2.new(math.clamp(v326 / 30, 0, 1), -28, 0, 3)

                    if v326 <= 0 then
                        local v327 = v235[v324]
                        if not v327 then
                            continue
                        end

                        v236[v324] = v327.expiresAt or 0
                        v327.frame:Destroy()
                        v235[v324] = nil
                    end
                end

                if v110 then
                    refreshInviteList()
                    fetchFriends()
                end
            end
        )

        players.PlayerRemoving:Connect(
            function()
                --[[
                  line: 1174
                  upvalues:
                    v110 (ref, index: 1)
                    refreshInviteList (ref, index: 2)
                ]]
                task.defer(
                    function()
                        --[[
                          line: 1175
                          upvalues:
                            v110 (ref, index: 1)
                            refreshInviteList (ref, index: 2)
                        ]]
                        if v110 then
                            refreshInviteList()
                        end
                    end
                )
            end
        )

        players.PlayerAdded:Connect(
            function()
                --[[
                  line: 1181
                  upvalues:
                    v110 (ref, index: 1)
                    refreshInviteList (ref, index: 2)
                ]]
                if v110 then
                    refreshInviteList()
                end
            end
        )

        a4.Debug.party = function(a328, a329)
            --[[
              line: 1187
              upvalues:
                openInviteList (copy, index: 1)
                v85 (ref,  index: 2)
                a4 (copy, index: 3)
                apply (copy, index: 4)
                v59 (ref,  index: 5)
                paintPremium (copy, index: 6)
                v117 (ref,  index: 7)
                timestamp2 (ref,  index: 8)
                refreshInviteList (ref,  index: 9)
                state2 (ref,  index: 10)
                timestamp (ref,  index: 11)
                members (copy, index: 12)
            ]]
            if a328 == "open" then
                openInviteList()
            elseif a328 == "close" then
                if v85 then
                    v85:Destroy()
                    v85 = nil
                    a4.MenuManager.PopFocus("PartyPop")
                end
            elseif a328 == "mock" then
                apply(a329)
            elseif a328 == "premiumMock" then
                if type(a329) ~= "table" then
                    v59 = {}
                else
                    v59 = a329
                end

                paintPremium()
            elseif a328 == "friends" then
                if type(a329) ~= "table" then
                    v117 = {}
                else
                    v117 = a329
                end

                timestamp2 = os.clock()
                refreshInviteList()
            end

            local v330 = {state = state2, age = os.clock() - timestamp, seats = #members(), pop = if v85 then v85.Name else false}
            return v330
        end

        a4.Party = {
            Root = ui2,
            Row = ui3,
            Size = (function()
                --[[
                  name: Size
                  line: 1209
                  upvalues:
                    state2 (ref, index: 1)
                ]]
                if state2.party ~= false
                    and type(state2.party) == "table"
                    and type(state2.party.members) == "table"
                then
                    return (math.max(1, #state2.party.members))
                end

                return 1
            end),
            Changed = changed,
            PadTarget = (function()
                --[[
                  name: PadTarget
                  line: 1214
                  upvalues:
                    v235 (copy, index: 1)
                    parent6 (copy, index: 2)
                ]]
                local v331

                for _, v333 in v235 do
                    if v333.frame.Parent then
                        if v331 then
                            local at = v333.at

                            if not (v331.at < at) then
                                continue
                            end
                        end

                        v331 = v333
                    end
                end

                if v331 and parent6.Visible then
                    return v331.accept
                end

                return nil
            end)
        }
    end)
}