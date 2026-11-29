local players = game:GetService("Players")
local Combat = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Combat"))
local tweenService = game:GetService("TweenService")
local collectionService = game:GetService("CollectionService")
local workspace = game:GetService("Workspace")
local runService = game:GetService("RunService")
local Tribes = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Tribes"))
local RankArt = require(script.Parent.Parent.RankArt)

return {
    Init = (function(a9)
        --[[
          name: Init
          line: 61
          upvalues:
            players (copy, index: 1)
            Tribes (copy, index: 2)
            collectionService (copy, index: 3)
            RankArt (copy, index: 4)
            tweenService (copy, index: 5)
            workspace (copy, index: 6)
            runService (copy, index: 7)
            Combat (copy, index: 8)
        ]]
        local ui = a9.UI
        local theme = a9.Theme
        local state = a9.State
        local colors = theme.Colors
        local fonts = theme.Fonts
        local localPlayer = players.LocalPlayer
        local textColor3 = Color3.fromRGB(226, 222, 212)
        local backgroundColor3 = theme.Lighten(colors.Ally, 0.1)
        local v18 = theme.Lighten(colors.Enemy, 0.05)
        local parent = ui.new("ScreenGui", {Name = "TR_Nameplates", ResetOnSpawn = false, DisplayOrder = 0, Parent = a9.PlayerGui})
        local parent2 = ui.new("ScreenGui", {Name = "TR_Plates", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = a9.PlayerGui})
        parent2.ScreenInsets = Enum.ScreenInsets.None
        local v21 = {}
        local raycastParams = RaycastParams.new()
        raycastParams.FilterType = Enum.RaycastFilterType.Exclude
        raycastParams.IgnoreWater = true

        local function modelName(character: Model)
            --[[
              name: modelName
              line: 125
              upvalues:
                players (copy, index: 1)
            ]]
            local displayName = character:GetAttribute("DisplayName")

            return if type(displayName) == "string" and displayName ~= "" then displayName elseif const player = players:GetPlayerFromCharacter(character) then player.DisplayName else character.Name
        end

        local function escape(text: string)
            --[[
              name: escape
              line: 134
            ]]
            return (string.gsub(string.gsub(string.gsub(text, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"))
        end

        local function levelOf(character)
            --[[
              name: levelOf
              line: 140
              upvalues:
                players (copy, index: 1)
            ]]
            local level = character:GetAttribute("Level")

            if type(level) ~= "number" then
                local player = players:GetPlayerFromCharacter(character)
                level = player and player:GetAttribute("Level")
            end

            if type(level) == "number" and 1 <= level then
                return (math.floor(level))
            end

            return nil
        end

        local function levelPrefix(character: Model)
            --[[
              name: levelPrefix
              line: 149
              upvalues:
                levelOf (copy, index: 1)
            ]]
            return if const v35 = levelOf(character) then (string.format("<font color=\"%s\">[%d]</font> ", "#AEB5C2", v35)) else ""
        end

        local function tribeOf(character)
            --[[
              name: tribeOf
              line: 156
              upvalues:
                players (copy, index: 1)
            ]]
            local tribeTag = character:GetAttribute("TribeTag")
            local tribeColor1 = character:GetAttribute("TribeColor1")

            if type(tribeTag) ~= "string" or tribeTag == "" then
                local player = players:GetPlayerFromCharacter(character)
                local tribeTag2 = player and player:GetAttribute("TribeTag")
                local tribeColor12 = player and player:GetAttribute("TribeColor1")
                tribeTag, tribeColor1 = tribeTag2, tribeColor12
            end

            if type(tribeTag) ~= "string" or tribeTag == "" then
                return nil, nil
            end

            if type(tribeColor1) ~= "number" then
                return tribeTag, 1
            end

            return tribeTag, tribeColor1
        end

        local function tribePrefix(character: Model, a45)
            --[[
              name: tribePrefix
              line: 169
              upvalues:
                tribeOf (copy, index: 1)
                Tribes (copy, index: 2)
            ]]
            local text, v47 = tribeOf(character)
            if not text then
                return ""
            end

            if not a45 then
                return "[" .. text .. "] "
            end

            return string.format("<font color=\"#%s\">[%s]</font> ", Tribes.TextColor(v47):ToHex(), (string.gsub(string.gsub(string.gsub(text, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")))
        end

        local function isFighterTagged(instance: Instance)
            --[[
              name: isFighterTagged
              line: 180
              upvalues:
                collectionService (copy, index: 1)
            ]]
            return collectionService:HasTag(instance, "Combatant") or collectionService:HasTag(instance, "Bot")
        end

        local function roleOf(character)
            --[[
              name: roleOf
              line: 184
              upvalues:
                state (copy, index: 1)
                players (copy, index: 2)
            ]]
            if not state.SeesMatch() then
                local matchId = character:GetAttribute("MatchId")
                local v53 = type(matchId) == "string" and matchId ~= ""

                if players:GetPlayerFromCharacter(character) and not v53 then
                    return "lobby"
                end

                return "none"
            end

            local v54 = state.SeenMatchId()
            local matchId = character:GetAttribute("MatchId")

            if type(v54) == "string" and v54 ~= "" and type(matchId) == "string" and matchId ~= "" and matchId ~= v54 then
                return "none"
            end

            local team = character:GetAttribute("Team")

            if type(team) ~= "number" then
                local player = players:GetPlayerFromCharacter(character)
                team = player and player:GetAttribute("Team")
            end

            if type(team) ~= "number" or team == 0 then
                return "none"
            end

            if team == state.MyTeam() then
                return "ally"
            end

            return "enemy"
        end

        local function ensureBillboard(a59)
            --[[
              name: ensureBillboard
              line: 208
              upvalues:
                ui (copy, index: 1)
                parent (copy, index: 2)
                players (copy, index: 3)
                fonts (copy, index: 4)
                textColor3 (copy, index: 5)
                colors (copy, index: 6)
            ]]
            local v60

            if a59.bb then
                return
            end

            local ui2 = ui.new("BillboardGui", {Name = "Plate", StudsOffsetWorldSpace = Vector3.new(0, 1.899999976158142, 0), LightInfluence = 0, AlwaysOnTop = false, MaxDistance = 90, ResetOnSpawn = false, Active = false, Enabled = false, Size = UDim2.new(5.5, 104, 0.6, 12), Parent = parent})
            local newUi = ui.new
            local v63 = {Name = "PlayerName", AutoLocalize = false, RichText = true, TextScaled = true, Size = UDim2.fromScale(1, 1)}
            local v64 = a59.model
            local displayName = v64:GetAttribute("DisplayName")

            if type(displayName) == "string" and displayName ~= "" then
                v60 = displayName
            else
                v60 = if const player = players:GetPlayerFromCharacter(v64) then player.DisplayName else v64.Name
            end

            v63.Text = v60
            v63.FontFace = fonts.Heavy
            v63.TextColor3 = textColor3
            v63.TextTruncate = Enum.TextTruncate.AtEnd
            v63.Parent = ui2
            local ui3 = newUi("TextLabel", v63)
            ui.new("UITextSizeConstraint", {MaxTextSize = 20, MinTextSize = 9, Parent = ui3})
            ui.TextStroke(colors.Void, 1.6, 0.15).Parent = ui3
            local bbRank = ui.new("Frame", {Name = "RankEmblem", BackgroundTransparency = 1, Visible = false, AnchorPoint = Vector2.new(1, 0.5), Parent = ui2})

            local function place()
                --[[
                  name: place
                  line: 246
                  upvalues:
                    ui3 (copy, index: 1)
                    bbRank (copy, index: 2)
                ]]
                local textBounds = ui3.TextBounds
                local v71 = math.max(10, (math.floor(textBounds.Y * 1.3)))
                bbRank.Size = UDim2.fromOffset(v71, v71)
                bbRank.Position = UDim2.new(0.5, -math.floor(textBounds.X / 2) - 2, 0.5, 0)
            end

            ui3:GetPropertyChangedSignal("TextBounds"):Connect(place)
            place()
            a59.bb = ui2
            a59.bbName = ui3
            a59.bbRank = bbRank
        end

        local function paintRank(a73)
            --[[
              name: paintRank
              line: 259
              upvalues:
                players (copy, index: 1)
                RankArt (copy, index: 2)
            ]]
            local bbRank = a73.bbRank
            if not bbRank then
                return
            end

            local v75 = players:GetPlayerFromCharacter(a73.model)
            if v75 then
                local v76 = false
                v75 = if v75 ~= players.LocalPlayer then v75:GetAttribute("Trophies") else v76
            end

            if type(v75) ~= "number" then
                bbRank.Visible = false
                return
            end

            RankArt.SetEmblem(bbRank, RankArt.Ranks.RankOf(v75))

            for _, child in bbRank:GetChildren() do
                if child:IsA("GuiObject") then
                    child.ZIndex = 2
                end
            end

            bbRank.Visible = true
        end

        local function playerOf(a80)
            --[[
              name: playerOf
              line: 280
              upvalues:
                players (copy, index: 1)
            ]]
            return players:GetPlayerFromCharacter(a80.model)
        end

        local function lobbyName(a82)
            --[[
              name: lobbyName
              line: 284
              upvalues:
                levelOf (copy, index: 1)
                tribeOf (copy, index: 2)
                Tribes (copy, index: 3)
                players (copy, index: 4)
            ]]
            local v83
            local v85 = if const v84 = levelOf(a82.model) then string.format("<font color=\"%s\">[%d]</font> ", "#AEB5C2", v84) else ""
            local text, v87 = tribeOf(a82.model)
            local v88 = not text and ""
                or string.format("<font color=\"#%s\">[%s]</font> ", Tribes.TextColor(v87):ToHex(), (string.gsub(string.gsub(string.gsub(text, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")))
            local v89 = a82.model
            local displayName = v89:GetAttribute("DisplayName")

            if type(displayName) == "string" and displayName ~= "" then
                v83 = displayName
            else
                v83 = if const player = players:GetPlayerFromCharacter(v89) then player.DisplayName else v89.Name
            end

            local v92 = v85 .. v88 .. string.gsub(string.gsub(string.gsub(v83, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")
            local player = players:GetPlayerFromCharacter(a82.model)
            local streak = player and player:GetAttribute("Streak")

            if type(streak) == "number" then
                if 2 <= streak then
                    return string.format("%s  <font color=\"#FFA24A\">🔥 %d</font>", v92, (math.floor(streak)))
                end
            end

            return v92
        end

        local function paintQueue(a96)
            --[[
              name: paintQueue
              line: 293
              upvalues:
                players (copy, index: 1)
                a9 (copy, index: 2)
                ui (copy, index: 3)
                parent (copy, index: 4)
                colors (copy, index: 5)
                theme (copy, index: 6)
                tweenService (copy, index: 7)
                fonts (copy, index: 8)
            ]]
            local player = players:GetPlayerFromCharacter(a96.model)

            if player == nil
                or player:GetAttribute("Queued") ~= true
                or a96.role ~= "lobby"
                or a96.head == nil
                or a9.HudHidden
            then
                if a96.queueBB then
                    a96.queueBB.Enabled = false
                end

                return
            end

            local text
            local queueFound = player:GetAttribute("QueueFound") == true
            local v100 = a96.queueBB
            if not v100 then
                v100 = ui.new("BillboardGui", {Name = "QueueTag", StudsOffsetWorldSpace = Vector3.new(0, 3.049999952316284, 0), LightInfluence = 0, AlwaysOnTop = false, MaxDistance = 90, ResetOnSpawn = false, Active = false, Size = UDim2.new(2.9, 36, 0.5, 9), Parent = parent})
                local parent2 = ui.new("Frame", {Name = "Pill", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, (ui.Corner(theme.Radius.Pill)), Parent = v100})
                ui.new("UIStroke", {Name = "Rim", Thickness = 1.5, Transparency = 0.2, Color = colors.Accent, Parent = parent2})
                ui.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0.04, 0), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent2})
                local newUi = ui.new
                local v103 = {Name = "Dot", Size = UDim2.fromScale(0.34, 0.34), SizeConstraint = Enum.SizeConstraint.RelativeYY, BackgroundColor3 = colors.Accent, LayoutOrder = 1, (ui.Corner(theme.Radius.Pill))}
                v103.Parent = parent2
                local propertyTable = {BackgroundTransparency = 0.75}
                tweenService:Create(newUi("Frame", v103), TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), propertyTable):Play()
                local parent3 = ui.new("TextLabel", {Name = "Label", Text = "IN QUEUE", TextScaled = true, LayoutOrder = 2, Size = UDim2.fromScale(0.72, 0.62), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = parent2})
                ui.new("UITextSizeConstraint", {MaxTextSize = 15, MinTextSize = 7, Parent = parent3})
                a96.queueBB = v100
            end

            local pill = v100:FindFirstChild("Pill")
            local v107 = if queueFound then colors.Success else colors.Accent
            pill:FindFirstChild("Dot").BackgroundColor3 = v107
            pill:FindFirstChild("Rim").Color = v107
            local label = pill:FindFirstChild("Label")

            if queueFound then
                text = "MATCH FOUND"
            else
                text = "IN QUEUE"
            end

            label.Text = text
            label.TextColor3 = if queueFound then colors.Success else colors.Text
            v100.Adornee = a96.head
            v100.Enabled = true
        end

        local function ensureFlat(a110)
            --[[
              name: ensureFlat
              line: 371
              upvalues:
                ui (copy, index: 1)
                parent2 (copy, index: 2)
                fonts (copy, index: 3)
                colors (copy, index: 4)
                backgroundColor3 (copy, index: 5)
            ]]
            if a110.flat then
                return a110.flat
            end

            local ui2 = ui.new("Frame", {Name = "Plate", Visible = false, AnchorPoint = Vector2.new(0.5, 1), Size = UDim2.fromOffset(220, 38), Parent = parent2})
            local scale = ui.new("UIScale", {Parent = ui2})
            local ui3 = ui.new("Frame", {Name = "NameRow", Size = UDim2.new(1, 0, 0, 22), (ui.List(Enum.FillDirection.Horizontal, 5, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = ui2})
            local ui4 = ui.new("TextLabel", {Name = "Level", Text = "", TextSize = 19, LayoutOrder = 1, Visible = false, Size = UDim2.fromOffset(0, 22), AutomaticSize = Enum.AutomaticSize.X, FontFace = fonts.Heavy, TextColor3 = Color3.fromHex("#AEB5C2"), Parent = ui3})
            local levelStroke = ui.TextStroke(colors.Void, 1.8, 0.1)
            levelStroke.Parent = ui4
            local newUi = ui.new
            local v117 = ui.new
            local v118 = {MaxSize = Vector2.new(168, 22)}
            local ui5 = newUi("TextLabel", {Name = "PlayerName", AutoLocalize = false, Size = UDim2.fromOffset(0, 22), AutomaticSize = Enum.AutomaticSize.X, Text = "", FontFace = fonts.Heavy, TextSize = 19, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 2, (v117("UISizeConstraint", v118)), Parent = ui3})
            local nameStroke = ui.TextStroke(colors.Void, 1.8, 0.1)
            nameStroke.Parent = ui5
            local ui6 = ui.new("Frame", {Name = "Bar", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -4), Size = UDim2.fromOffset(96, 8), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, (ui.Corner(4)), Parent = ui2})
            v117 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(1, 1), BackgroundColor3 = backgroundColor3, (ui.Corner(4)), Parent = ui6})
            local ui7 = ui.new("Frame", {Name = "Armor", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -13), Size = UDim2.fromOffset(96, 4), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.4, Visible = false, (ui.Corner(2)), Parent = ui2})
            local armorFill = ui.new("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Armor, (ui.Corner(2)), Parent = ui7})
            local ui8 = ui.new("Frame", {Name = "Chevron", ClipsDescendants = true, Visible = false, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -15), Size = UDim2.fromOffset(18, 12), Parent = ui2})
            ui.new("Frame", {Name = "Tri", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromOffset(15, 15), Rotation = 45, BackgroundColor3 = backgroundColor3, (ui.Stroke(colors.Void, 1.5, 0.2)), Parent = ui8})
            local flat = {bucket = 0, mode = "full", faded = false, frame = ui2, scale = scale, row = ui3, level = ui4, levelStroke = levelStroke, name = ui5, nameStroke = nameStroke, barBg = ui6, fill = v117, chevron = ui8, armorBg = ui7, armorFill = armorFill}
            a110.flat = flat

            return flat
        end

        local function paintArmor(a127)
            --[[
              name: paintArmor
              line: 480
            ]]
            local flat = a127.flat
            if not flat then
                return
            end

            local maxArmor = a127.model:GetAttribute("MaxArmor")
            local armor = a127.model:GetAttribute("Armor")

            if type(maxArmor) ~= "number" then
                maxArmor = 0
            end

            if type(armor) ~= "number" then
                armor = 0
            end

            flat.armorBg.Visible = 0 < maxArmor and 0 < armor and (flat.mode ~= "bar")

            if 0 < maxArmor then
                flat.armorFill.Size = UDim2.fromScale(math.clamp(armor / maxArmor, 0, 1), 1)
            end
        end

        local function healthFrac(a132)
            --[[
              name: healthFrac
              line: 495
            ]]
            local hum = a132.hum
            if not hum then
                return 1
            end

            if 0 < hum.MaxHealth then
                return (math.clamp(hum.Health / hum.MaxHealth, 0, 1))
            end

            return 0
        end

        local function alive(a135)
            --[[
              name: alive
              line: 503
            ]]
            return (a135.hum == nil) or (0 < a135.hum.Health)
        end

        local function setFaded(faded2, faded: boolean)
            --[[
              name: setFaded
              line: 508
            ]]
            if faded2.faded == faded then
                return
            end

            faded2.faded = faded
            local v139 = faded and 0.4 or 0
            faded2.name.TextTransparency = v139
            faded2.nameStroke.Transparency = faded and 0.5 or 0.1
            faded2.level.TextTransparency = v139
            faded2.levelStroke.Transparency = faded and 0.5 or 0.1
            faded2.fill.BackgroundTransparency = v139
            faded2.barBg.BackgroundTransparency = faded and 0.6 or 0.3
            faded2.chevron:FindFirstChild("Tri").BackgroundTransparency = v139
        end

        local function setMode(mode2, mode)
            --[[
              name: setMode
              line: 524
            ]]
            if mode2.mode == mode then
                return
            end

            mode2.mode = mode
            mode2.row.Visible = mode == "full"
            mode2.chevron.Visible = mode == "far"
        end

        local v143 = setmetatable({}, {__mode = "k"})

        local function paintOutline(a145)
            --[[
              name: paintOutline
              line: 540
              upvalues:
                v143 (copy, index: 1)
                colors (copy, index: 2)
            ]]
            local outline = a145.outline
            if not outline then
                return
            end

            local gunFinal = a145.model:GetAttribute("GunFinal") == true
            local v148 = gunFinal and os.clock() < (v143[a145.model] or 0)
            outline.OutlineColor = if gunFinal then colors.Gold else colors.Enemy
            outline.OutlineTransparency = gunFinal and 0.05 or 0.35
            outline.DepthMode = if v148 then Enum.HighlightDepthMode.AlwaysOnTop else Enum.HighlightDepthMode.Occluded
        end

        local function setOutline(outline, a151: boolean)
            --[[
              name: setOutline
              line: 552
              upvalues:
                colors (copy, index: 1)
                paintOutline (copy, index: 2)
            ]]
            if a151 and not outline.outline then
                local trEnemyOutline = Instance.new("Highlight")
                trEnemyOutline.Name = "TR_EnemyOutline"
                trEnemyOutline.Adornee = outline.model
                trEnemyOutline.DepthMode = Enum.HighlightDepthMode.Occluded
                trEnemyOutline.FillTransparency = 1
                trEnemyOutline.OutlineTransparency = 0.35
                trEnemyOutline.OutlineColor = colors.Enemy
                trEnemyOutline.Parent = outline.model
                outline.outline = trEnemyOutline
                paintOutline(outline)

                return
            end

            if not a151 and outline.outline then
                outline.outline:Destroy()
                outline.outline = nil
            end
        end

        local v153 = {}
        local values = table.create(12, 0)
        local values2 = table.create(12, 0)
        local values3 = table.create(12, 0)
        local values4 = table.create(12, 0)

        local function byDistance(left, right)
            --[[
              name: byDistance
              line: 576
            ]]
            return left.dist < right.dist
        end

        local function overlaps(endIndex: number, a163, a164, a165, a166)
            --[[
              name: overlaps
              line: 579
              upvalues:
                values (copy, index: 1)
                values3 (copy, index: 2)
                values2 (copy, index: 3)
                values4 (copy, index: 4)
            ]]
            for valueKey = 1, endIndex do
                if a163 < values[valueKey] + values3[valueKey] then
                    local v168 = a163 + a165

                    if values[valueKey] < v168 and a164 < values2[valueKey] + values4[valueKey] then
                        local v169 = a164 + a166

                        if values2[valueKey] < v169 then
                            return true
                        end
                    end
                end
            end

            return false
        end

        local renderSteppedConnection = nil

        local function step()
            --[[
              name: step
              line: 589
              upvalues:
                workspace (copy, index: 1)
                a9 (copy, index: 2)
                v153 (copy, index: 3)
                byDistance (copy, index: 4)
                ui (copy, index: 5)
                overlaps (copy, index: 6)
                values (copy, index: 7)
                values2 (copy, index: 8)
                values3 (copy, index: 9)
                values4 (copy, index: 10)
            ]]
            local camera = workspace.CurrentCamera
            if not camera then
                return
            end

            local position = camera.CFrame.Position
            local hudHidden = a9.HudHidden

            for _, v176 in v153 do
                local head = v176.head
                v176.onScreen = false

                if head and v176.flat then
                    local worldPoint = head.Position + Vector3.new(0, 1.899999976158142, 0)
                    v176.dist = (worldPoint - position).Magnitude
                    local v179, v180 = camera:WorldToViewportPoint(worldPoint)
                    local v181 = v176.role ~= "ally" and 200 or 450
                    v176.onScreen = v180 and 0 < v179.Z and v176.dist <= v181 and not hudHidden
                    v176.sx, v176.sy = v179.X, v179.Y
                    continue
                end

                v176.dist = math.huge
            end

            table.sort(v153, byDistance)
            local v182 = 0
            local v183 = 0
            local v184 = -1
            local scoreboard = a9.Scoreboard

            if scoreboard and scoreboard.Parent and 0 < scoreboard.AbsoluteSize.X then
                local parent = scoreboard.Parent

                if parent.Visible then
                    v182 = scoreboard.AbsolutePosition.X - 8
                    v183 = scoreboard.AbsolutePosition.X + scoreboard.AbsoluteSize.X + 8
                    v184 = scoreboard.AbsolutePosition.Y + scoreboard.AbsoluteSize.Y + 6
                end
            end

            local writeIndex = 0
            local scale = ui.Scale
            local v189 = ui.Compact and 1.3 or 1
            local v190 = scale * v189

            for _, v192 in v153 do
                if const flat = v192.flat then
                    if v192.onScreen then
                        local v194, v195
                        local bucket = v192.dist < 35 and 1 or v192.dist < 90 and 2 or 3

                        if bucket ~= flat.bucket then
                            flat.bucket = bucket
                            flat.scale.Scale = v190 * ((bucket ~= 1 and (bucket ~= 2 and 0.72 or 0.85)) or 1)
                        end

                        local scale2 = flat.scale.Scale
                        local mode = v192.role == "ally" and 60 < v192.dist and "far" or "full"
                        local v199 = ((mode ~= "full" and (mode ~= "far" and 14 or 26)) or 38) * scale2

                        if mode == "full" then
                            v194 = 150
                            v195 = v192
                        else
                            v194 = 100
                            v195 = v192
                        end

                        local v200 = v194 * scale2
                        local v201 = v195.sx - v200 / 2
                        local v202 = v195.sy
                        local count = 0

                        while count < 2 and overlaps(writeIndex, v201, v202 - v199, v200, v199) do
                            v202 -= v199 + 2
                            count += 1
                        end

                        if overlaps(writeIndex, v201, v202 - v199, v200, v199) then
                            mode = "bar"
                            v199 = 14 * scale2
                        end

                        if 0 < v184 and v182 < v195.sx and v195.sx < v183 and v202 - v199 < v184 then
                            v202 = v184 + v199
                        end

                        if writeIndex < 12 then
                            writeIndex += 1
                            values[writeIndex], values2[writeIndex] = v201, v202 - v199
                            values3[writeIndex] = v200
                            values4[writeIndex] = v199
                        end

                        if flat.mode ~= mode then
                            flat.mode = mode
                            flat.row.Visible = mode == "full"
                            flat.chevron.Visible = mode == "far"
                        end

                        flat.frame.Position = UDim2.fromOffset(math.floor(v195.sx + 0.5), (math.floor(v202 + 0.5)))
                        flat.frame.Visible = true
                    else
                        flat.frame.Visible = false
                    end
                end
            end
        end

        local function wantsPlate(a205)
            --[[
              name: wantsPlate
              line: 666
            ]]
            local v206 = false

            if a205.head ~= nil then
                v206 = a205.hum == nil or 0 < a205.hum.Health
                return v206 and (a205.role == "ally" or a205.role == "enemy" and a205.visibleLOS)
            end

            return v206
        end

        local function wantsOutline(a208)
            --[[
              name: wantsOutline
              line: 669
            ]]
            local v209 = false

            if a208.role == "enemy" then
                v209 = a208.hum == nil or 0 < a208.hum.Health
                return v209 and a208.head ~= nil and not a208.smoked
            end

            return v209
        end

        local function refreshActive()
            --[[
              name: refreshActive
              line: 672
              upvalues:
                v153 (copy, index: 1)
                v21 (copy, index: 2)
                setOutline (copy, index: 3)
                renderSteppedConnection (ref,  index: 4)
                runService (copy, index: 5)
                step (copy, index: 6)
                alive (copy, index: 7)
            ]]
            table.clear(v153)

            for _, outline in v21 do
                local v213 = outline.head ~= nil
                    and alive(outline)
                    and (outline.role == "ally" or outline.role == "enemy" and outline.visibleLOS)
                v213 = v213 and #v153 < 12
                outline.listed = v213

                if v213 then
                    table.insert(v153, outline)
                elseif outline.flat then
                    outline.flat.frame.Visible = false
                end

                local v214 = outline.role == "enemy"
                    and alive(outline)
                    and outline.head ~= nil
                    and not outline.smoked
                setOutline(outline, v214)
            end

            if 0 < #v153 and not renderSteppedConnection then
                renderSteppedConnection = runService.RenderStepped:Connect(step)
                return
            end

            if #v153 == 0 and renderSteppedConnection then
                renderSteppedConnection:Disconnect()
                renderSteppedConnection = nil
            end
        end

        ui.ScaleChanged:Connect(
            function()
                --[[
                  line: 691
                  upvalues:
                    v21 (copy, index: 1)
                ]]
                for _, v216 in v21 do
                    if v216.flat then
                        v216.flat.bucket = 0
                    end
                end
            end
        )

        local function paint(a218)
            --[[
              name: paint
              line: 699
              upvalues:
                ensureFlat (copy, index: 1)
                backgroundColor3 (copy, index: 2)
                v18 (copy, index: 3)
                levelOf (copy, index: 4)
                tribeOf (copy, index: 5)
                players (copy, index: 6)
                paintArmor (copy, index: 7)
                a9 (copy, index: 8)
                ensureBillboard (copy, index: 9)
                lobbyName (copy, index: 10)
                paintRank (copy, index: 11)
                paintQueue (copy, index: 12)
                refreshActive (copy, index: 13)
            ]]
            local role = a218.role

            if role == "ally" or role == "enemy" then
                local v220 = ensureFlat(a218)
                local v221 = if role == "ally" then backgroundColor3 else v18
                local v222 = levelOf(a218.model)
                v220.level.Text = not v222 and "" or string.format("[%d]", v222)
                local v223
                local v224
                v220.level.Visible = v222 ~= nil
                local name = v220.name
                local v227 = if const v226 = tribeOf(a218.model) then "[" .. v226 .. "] " else ""
                local v228 = a218.model
                local displayName = v228:GetAttribute("DisplayName")

                if type(displayName) == "string" and displayName ~= "" then
                    v223 = displayName
                else
                    v223 = if const player = players:GetPlayerFromCharacter(v228) then player.DisplayName else v228.Name
                end

                name.Text = v227 .. v223
                v220.name.TextColor3 = v221
                v220.fill.BackgroundColor3 = v221
                local fill = v220.fill
                local udim2FromScale = UDim2.fromScale
                v224 = if const hum = a218.hum then not (0 < hum.MaxHealth) and 0
                    or math.clamp(hum.Health / hum.MaxHealth, 0, 1) else 1
                fill.Size = udim2FromScale(v224, 1)
                v220.chevron:FindFirstChild("Tri").BackgroundColor3 = v221
                paintArmor(a218)

                if role == "enemy" and v220.faded ~= false then
                    v220.faded = false
                    v220.name.TextTransparency = 0
                    v220.nameStroke.Transparency = 0.1
                    v220.level.TextTransparency = 0
                    v220.levelStroke.Transparency = 0.1
                    v220.fill.BackgroundTransparency = 0
                    v220.barBg.BackgroundTransparency = 0.3
                    v220.chevron:FindFirstChild("Tri").BackgroundTransparency = 0
                end
            end

            if a218.bb then
                a218.bb.Enabled = role == "lobby" and a218.head ~= nil and not a9.HudHidden
            elseif role == "lobby" then
                ensureBillboard(a218)
                a218.bb.Enabled = a218.head ~= nil and not a9.HudHidden
            end

            if a218.bb and a218.head then
                a218.bb.Adornee = a218.head
                a218.bbName.Text = lobbyName(a218)
                paintRank(a218)
            end

            paintQueue(a218)
            refreshActive()
        end

        local function setHealth(health)
            --[[
              name: setHealth
              line: 732
              upvalues:
                refreshActive (copy, index: 1)
                alive (copy, index: 2)
            ]]
            if health.flat then
                local v236
                local fill = health.flat.fill
                local udim2FromScale = UDim2.fromScale
                v236 = if const hum = health.hum then not (0 < hum.MaxHealth) and 0
                    or math.clamp(hum.Health / hum.MaxHealth, 0, 1) else 1
                fill.Size = udim2FromScale(v236, 1)
            end

            local wasAlive = alive(health)

            if wasAlive ~= health.wasAlive then
                health.wasAlive = wasAlive
                refreshActive()
            end
        end

        local function detach(a242)
            --[[
              name: detach
              line: 745
              upvalues:
                v21 (copy, index: 1)
                refreshActive (copy, index: 2)
            ]]
            local v243 = v21[a242]
            if not v243 then
                return
            end

            v21[a242] = nil

            for _, conn in v243.conns do
                conn:Disconnect()
            end

            if v243.outline then
                v243.outline:Destroy()
                v243.outline = nil
            end

            if v243.bb then
                v243.bb:Destroy()
            end

            if v243.queueBB then
                v243.queueBB:Destroy()
            end

            if v243.flat then
                v243.flat.frame:Destroy()
            end

            refreshActive()
        end

        local function hookHead(a247)
            --[[
              name: hookHead
              line: 767
              upvalues:
                paint (copy, index: 1)
            ]]
            local head = a247.model:FindFirstChild("Head")
            a247.head = if head and head:IsA("BasePart") then head else nil
            paint(a247)
        end

        local function hookHumanoid(a250, hum)
            --[[
              name: hookHumanoid
              line: 773
              upvalues:
                refreshActive (copy, index: 1)
                alive (copy, index: 2)
            ]]
            a250.hum = hum
            pcall(
                function()
                    --[[
                      line: 775
                      upvalues:
                        hum (copy, index: 1)
                    ]]
                    hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                end
            )

            table.insert(
                a250.conns,
                hum.HealthChanged:Connect(
                    function()
                        --[[
                          line: 778
                          upvalues:
                            a250 (copy, index: 1)
                            refreshActive (copy, index: 2)
                        ]]
                        if a250.flat then
                            local v252
                            local fill = a250.flat.fill
                            local udim2FromScale = UDim2.fromScale
                            v252 = if const hum = a250.hum then not (0 < hum.MaxHealth) and 0
                                or math.clamp(hum.Health / hum.MaxHealth, 0, 1) else 1
                            fill.Size = udim2FromScale(v252, 1)
                        end

                        local wasAlive = a250.hum == nil or 0 < a250.hum.Health

                        if wasAlive ~= a250.wasAlive then
                            a250.wasAlive = wasAlive
                            refreshActive()
                        end
                    end
                )
            )

            if a250.flat then
                local v257
                local fill = a250.flat.fill
                local udim2FromScale = UDim2.fromScale
                v257 = if const hum2 = a250.hum then not (0 < hum2.MaxHealth) and 0
                    or math.clamp(hum2.Health / hum2.MaxHealth, 0, 1) else 1
                fill.Size = udim2FromScale(v257, 1)
            end

            local wasAlive = alive(a250)

            if wasAlive ~= a250.wasAlive then
                a250.wasAlive = wasAlive
                refreshActive()
            end
        end

        local v262 = false

        local function attach(model)
            --[[
              name: attach
              line: 785
              upvalues:
                v21 (copy, index: 1)
                localPlayer (copy, index: 2)
                v262 (ref,  index: 3)
                roleOf (copy, index: 4)
                hookHumanoid (copy, index: 5)
                paint (copy, index: 6)
                v143 (copy, index: 7)
                paintOutline (copy, index: 8)
                paintArmor (copy, index: 9)
                detach (copy, index: 10)
            ]]
            if not v21[model] then
                if model ~= localPlayer.Character or v262 then
                    local head
                    local v266 = {head = nil, bb = nil, bbName = nil, bbRank = nil, queueBB = nil, flat = nil, hum = nil, visibleLOS = false, wasAlive = true, listed = false, smoked = false, outline = nil, sx = 0, sy = 0, dist = 0, onScreen = false, model = model, conns = {}, role = roleOf(model)}
                    v21[model] = v266

                    if const humanoid = model:FindFirstChildOfClass("Humanoid") then
                        hookHumanoid(v266, humanoid)
                    end

                    table.insert(
                        v266.conns,
                        model.ChildAdded:Connect(
                            function(hum)
                                --[[
                                  line: 815
                                  upvalues:
                                    v266 (copy, index: 1)
                                    paint (copy, index: 2)
                                    hookHumanoid (copy, index: 3)
                                ]]
                                if hum.Name ~= "Head" then
                                    if hum:IsA("Humanoid") and not v266.hum then
                                        hookHumanoid(v266, hum)
                                    end

                                    return
                                end

                                local v269 = v266
                                local head = v269.model:FindFirstChild("Head")
                                v269.head = if head and head:IsA("BasePart") then head else nil
                                paint(v269)
                            end
                        )
                    )

                    table.insert(
                        v266.conns,
                        model.ChildRemoved:Connect(
                            function(a271)
                                --[[
                                  line: 822
                                  upvalues:
                                    v266 (copy, index: 1)
                                    paint (copy, index: 2)
                                ]]
                                if a271.Name == "Head" then
                                    local v272 = v266
                                    local head = v272.model:FindFirstChild("Head")
                                    v272.head = if head and head:IsA("BasePart") then head else nil
                                    paint(v272)
                                end
                            end
                        )
                    )

                    table.insert(
                        v266.conns,
                        model.AttributeChanged:Connect(
                            function(a274)
                                --[[
                                  line: 827
                                  upvalues:
                                    v266 (copy, index: 1)
                                    roleOf (copy, index: 2)
                                    model (copy, index: 3)
                                    paint (copy, index: 4)
                                    v143 (copy, index: 5)
                                    v21 (copy, index: 6)
                                    paintOutline (copy, index: 7)
                                ]]
                                if a274 == "Team" or a274 == "MatchId" or a274 == "DisplayName" or a274 == "Level" then
                                    v266.role = roleOf(model)
                                    paint(v266)

                                    return
                                end

                                if a274 == "GunFinal" then
                                    if model:GetAttribute("GunFinal") == true then
                                        v143[model] = os.clock() + 4

                                        task.delay(
                                            4.05,
                                            function()
                                                --[[
                                                  line: 834
                                                  upvalues:
                                                    v21 (copy, index: 1)
                                                    model (copy, index: 2)
                                                    v266 (copy, index: 3)
                                                    paintOutline (copy, index: 4)
                                                ]]
                                                if v21[model] == v266 then
                                                    paintOutline(v266)
                                                end
                                            end
                                        )
                                    end

                                    paintOutline(v266)
                                end
                            end
                        )
                    )

                    table.insert(
                        v266.conns,
                        model:GetAttributeChangedSignal("Armor"):Connect(
                            function()
                                --[[
                                  line: 843
                                  upvalues:
                                    paintArmor (copy, index: 1)
                                    v266 (copy, index: 2)
                                ]]
                                paintArmor(v266)
                            end
                        )
                    )
                    table.insert(
                        v266.conns,
                        model:GetAttributeChangedSignal("MaxArmor"):Connect(
                            function()
                                --[[
                                  line: 846
                                  upvalues:
                                    paintArmor (copy, index: 1)
                                    v266 (copy, index: 2)
                                ]]
                                paintArmor(v266)
                            end
                        )
                    )

                    table.insert(
                        v266.conns,
                        model.AncestryChanged:Connect(
                            function(a275, a276)
                                --[[
                                  line: 849
                                  upvalues:
                                    detach (copy, index: 1)
                                    model (copy, index: 2)
                                ]]
                                if not a276 then
                                    detach(model)
                                end
                            end
                        )
                    )

                    local head2 = v266.model:FindFirstChild("Head")

                    if not head2 or not head2:IsA("BasePart") then
                        head = nil
                        v266.head = head
                        paint(v266)

                        return
                    end

                    head = head2
                    v266.head = head
                    paint(v266)
                end
            end
        end

        local function watchPlayer(player: Player?)
            --[[
              name: watchPlayer
              line: 858
              upvalues:
                localPlayer (copy, index: 1)
                v262 (ref,  index: 2)
                detach (copy, index: 3)
                workspace (copy, index: 4)
                attach (copy, index: 5)
                v21 (copy, index: 6)
                roleOf (copy, index: 7)
                paint (copy, index: 8)
                paintQueue (copy, index: 9)
                lobbyName (copy, index: 10)
                paintRank (copy, index: 11)
            ]]
            if player == localPlayer and not v262 then
                return
            end

            local character = nil
            local v281 = nil

            local function setChar(character2)
                --[[
                  name: setChar
                  line: 864
                  upvalues:
                    character (ref,  index: 1)
                    detach (copy, index: 2)
                    v281 (ref,  index: 3)
                    workspace (copy, index: 4)
                    attach (copy, index: 5)
                ]]
                if character ~= character2 then
                    if character then
                        detach(character)
                    end

                    if v281 then
                        v281:Disconnect()
                        v281 = nil
                    end

                    character = character2

                    if character2 then
                        v281 = character2.AncestryChanged:Connect(
                            function()
                                --[[
                                  line: 879
                                  upvalues:
                                    character (ref,  index: 1)
                                    character2 (copy, index: 2)
                                    workspace (copy, index: 3)
                                    attach (copy, index: 4)
                                ]]
                                if character == character2 and character2:IsDescendantOf(workspace) then
                                    attach(character2)
                                end
                            end
                        )
                    end
                end

                if character2 and character2:IsDescendantOf(workspace) then
                    attach(character2)
                end
            end

            player.CharacterAdded:Connect(setChar)

            player.CharacterRemoving:Connect(
                function(character2: Model)
                    --[[
                      line: 891
                      upvalues:
                        character (ref,  index: 1)
                        detach (copy, index: 2)
                        v281 (ref,  index: 3)
                    ]]
                    if character2 ~= character then
                        detach(character2)
                    elseif character ~= nil then
                        if character then
                            detach(character)
                        end

                        if v281 then
                            v281:Disconnect()
                            v281 = nil
                        end

                        character = nil
                    end
                end
            )

            player:GetPropertyChangedSignal("Character"):Connect(
                function()
                    --[[
                      line: 898
                      upvalues:
                        setChar (copy, index: 1)
                        player (copy, index: 2)
                    ]]
                    setChar(player.Character)
                end
            )

            player:GetAttributeChangedSignal("Team"):Connect(
                function()
                    --[[
                      line: 901
                      upvalues:
                        player (copy, index: 1)
                        v21 (copy, index: 2)
                        roleOf (copy, index: 3)
                        paint (copy, index: 4)
                    ]]
                    local character = player.Character

                    if const v286 = character and v21[character] then
                        v286.role = roleOf(character)
                        paint(v286)
                    end
                end
            )

            for _, attribute in {"Queued", "QueueFound"} do
                player:GetAttributeChangedSignal(attribute):Connect(
                    function()
                        --[[
                          line: 910
                          upvalues:
                            player (copy, index: 1)
                            v21 (copy, index: 2)
                            paintQueue (copy, index: 3)
                        ]]
                        local v289 = player.Character
                        v289 = v289 and v21[v289]

                        if v289 then
                            paintQueue(v289)
                        end
                    end
                )
            end

            player:GetAttributeChangedSignal("Streak"):Connect(
                function()
                    --[[
                      line: 918
                      upvalues:
                        player (copy, index: 1)
                        v21 (copy, index: 2)
                        lobbyName (copy, index: 3)
                    ]]
                    local v290 = player.Character
                    v290 = v290 and v21[v290]

                    if v290 and v290.bbName then
                        v290.bbName.Text = lobbyName(v290)
                    end
                end
            )

            player:GetAttributeChangedSignal("Trophies"):Connect(
                function()
                    --[[
                      line: 925
                      upvalues:
                        player (copy, index: 1)
                        v21 (copy, index: 2)
                        paintRank (copy, index: 3)
                    ]]
                    local v291 = player.Character
                    v291 = v291 and v21[v291]

                    if v291 then
                        paintRank(v291)
                    end
                end
            )

            player:GetAttributeChangedSignal("TribeTag"):Connect(
                function()
                    --[[
                      line: 934
                      upvalues:
                        player (copy, index: 1)
                        v21 (copy, index: 2)
                        paint (copy, index: 3)
                    ]]
                    local v292 = player.Character
                    v292 = v292 and v21[v292]

                    if v292 then
                        paint(v292)
                    end
                end
            )

            player:GetAttributeChangedSignal("Level"):Connect(
                function()
                    --[[
                      line: 941
                      upvalues:
                        player (copy, index: 1)
                        v21 (copy, index: 2)
                        paint (copy, index: 3)
                    ]]
                    local v293 = player.Character
                    v293 = v293 and v21[v293]

                    if v293 then
                        paint(v293)
                    end
                end
            )

            setChar(player.Character)
        end

        for _, player in players:GetPlayers() do
            watchPlayer(player)
        end

        players.PlayerAdded:Connect(watchPlayer)
        local ui2 = nil
        local ui3 = nil
        local v298 = nil

        local function cameraModule()
            --[[
              name: cameraModule
              line: 962
              upvalues:
                v298 (ref, index: 1)
            ]]
            if v298 == nil then
                local success, Camera = pcall(
                    function()
                        --[[
                          line: 964
                        ]]
                        return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Camera")))
                    end
                )

                if not success or type(Camera) ~= "table" then
                    v298 = false
                else
                    v298 = Camera
                end
            end

            return v298 or nil
        end

        local function drawnPart(a303)
            --[[
              name: drawnPart
              line: 971
              upvalues:
                v298 (ref, index: 1)
            ]]
            if v298 == nil then
                local success, Camera = pcall(
                    function()
                        --[[
                          line: 964
                        ]]
                        return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Camera")))
                    end
                )

                if not success or type(Camera) ~= "table" then
                    v298 = false
                else
                    v298 = Camera
                end
            end

            local v306 = v298 or nil

            if v306 and type(v306.Drawn) == "function" then
                local success, result = pcall(v306.Drawn, a303)

                if success and typeof(result) == "Instance" then
                    return result
                end
            end

            return a303
        end

        local function paintSelf()
            --[[
              name: paintSelf
              line: 981
              upvalues:
                localPlayer (copy, index: 1)
                state (copy, index: 2)
                a9 (copy, index: 3)
                v262 (ref,  index: 4)
                ui2 (ref,  index: 5)
                ui (copy, index: 6)
                parent (copy, index: 7)
                fonts (copy, index: 8)
                colors (copy, index: 9)
                ui3 (ref,  index: 10)
                v298 (ref,  index: 11)
            ]]
            local streak = localPlayer:GetAttribute("Streak")
            local character = localPlayer.Character
            local head = character and character:FindFirstChild("Head")

            if type(streak) ~= "number"
                or not (2 <= streak)
                or head == nil
                or state.SeesMatch()
                or a9.HudHidden
                or v262
            then
                if ui2 then
                    ui2.Enabled = false
                end

                return
            end

            local v313

            if not ui2 then
                local parent2 = ui.new("BillboardGui", {Name = "MyStreak", StudsOffsetWorldSpace = Vector3.new(0, 1.899999976158142, 0), LightInfluence = 0, AlwaysOnTop = false, MaxDistance = 90, ResetOnSpawn = false, Active = false, Size = UDim2.new(2.2, 40, 0.6, 12), Parent = parent})
                local parent3 = ui.new("TextLabel", {Name = "Streak", Text = "", TextScaled = true, Size = UDim2.fromScale(1, 1), FontFace = fonts.Heavy, TextColor3 = Color3.fromRGB(255, 162, 74), Parent = parent2})
                ui.new("UITextSizeConstraint", {MaxTextSize = 22, MinTextSize = 10, Parent = parent3})
                ui.TextStroke(colors.Void, 1.6, 0.15).Parent = parent3
                ui2 = parent2
                ui3 = parent3
            end

            local ui4 = ui2

            if v298 == nil then
                local success, Camera = pcall(
                    function()
                        --[[
                          line: 964
                        ]]
                        return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Camera")))
                    end
                )

                if not success or type(Camera) ~= "table" then
                    v298 = false
                else
                    v298 = Camera
                end
            end

            local v319 = v298 or nil

            if not v319 or type(v319.Drawn) ~= "function" then
                v313 = head
            else
                local success, result = pcall(v319.Drawn, head)

                if not success or typeof(result) ~= "Instance" then
                    v313 = head
                else
                    v313 = result
                end
            end

            ui4.Adornee = v313
            ui3.Text = string.format("🔥 %d", (math.floor(streak)))
            ui4.Enabled = true
        end

        localPlayer:GetAttributeChangedSignal("Streak"):Connect(paintSelf)

        task.spawn(
            function()
                --[[
                  line: 1026
                  upvalues:
                    v298 (ref,  index: 1)
                    paintSelf (copy, index: 2)
                ]]
                if v298 == nil then
                    local success, Camera = pcall(
                        function()
                            --[[
                              line: 964
                            ]]
                            return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Camera")))
                        end
                    )

                    if not success or type(Camera) ~= "table" then
                        v298 = false
                    else
                        v298 = Camera
                    end
                end

                local v324 = v298 or nil
                v324 = v324 and v324.DrawnChanged

                if v324 then
                    v324:Connect(
                        function()
                            --[[
                              line: 1030
                              upvalues:
                                paintSelf (copy, index: 1)
                            ]]
                            task.defer(paintSelf)
                        end
                    )
                end
            end
        )

        localPlayer.CharacterAdded:Connect(
            function(character: Model)
                --[[
                  line: 1035
                  upvalues:
                    paintSelf (copy, index: 1)
                ]]
                character:WaitForChild("Head", 10)
                paintSelf()
            end
        )

        state.PlayerStateChanged:Connect(paintSelf)
        a9.HudHiddenChanged:Connect(paintSelf)
        task.defer(paintSelf)

        for _, tag in {"Combatant", "Bot"} do
            for _, character in collectionService:GetTagged(tag) do
                if character:IsA("Model") and not players:GetPlayerFromCharacter(character) then
                    attach(character)
                end
            end

            collectionService:GetInstanceAddedSignal(tag):Connect(
                function(character)
                    --[[
                      name: addFighter
                      line: 1044
                      upvalues:
                        players (copy, index: 1)
                        attach (copy, index: 2)
                    ]]
                    if character:IsA("Model") and not players:GetPlayerFromCharacter(character) then
                        attach(character)
                    end
                end
            )

            collectionService:GetInstanceRemovedSignal(tag):Connect(
                function(character)
                    --[[
                      line: 1054
                      upvalues:
                        collectionService (copy, index: 1)
                        players (copy, index: 2)
                        detach (copy, index: 3)
                    ]]
                    if character:IsA("Model") then
                        local hasTag = collectionService:HasTag(character, "Combatant")
                            or collectionService:HasTag(character, "Bot")

                        if not hasTag and not players:GetPlayerFromCharacter(character) then
                            detach(character)
                        end
                    end
                end
            )
        end

        local function repaintAll()
            --[[
              name: repaintAll
              line: 1062
              upvalues:
                v21 (copy, index: 1)
                roleOf (copy, index: 2)
                paint (copy, index: 3)
            ]]
            for character, v335 in v21 do
                v335.role = roleOf(character)
                paint(v335)
            end
        end

        state.PlayerStateChanged:Connect(repaintAll)
        state.WatchChanged:Connect(repaintAll)

        state.AttrChanged:Connect(
            function(a336)
                --[[
                  line: 1070
                  upvalues:
                    repaintAll (copy, index: 1)
                ]]
                if a336 == "Team" or a336 == "MatchId" then
                    repaintAll()
                end
            end
        )

        state.MatchChanged:Connect(
            function()
                --[[
                  line: 1075
                  upvalues:
                    v21 (copy, index: 1)
                    roleOf (copy, index: 2)
                    paint (copy, index: 3)
                ]]
                for character, v338 in v21 do
                    local role = roleOf(character)

                    if role ~= v338.role then
                        v338.role = role
                        paint(v338)
                    end
                end
            end
        )

        a9.HudHiddenChanged:Connect(
            function()
                --[[
                  line: 1084
                  upvalues:
                    v21 (copy, index: 1)
                    a9 (copy, index: 2)
                    paintQueue (copy, index: 3)
                ]]
                for _, v341 in v21 do
                    if v341.flat and a9.HudHidden then
                        v341.flat.frame.Visible = false
                    end

                    if v341.bb then
                        v341.bb.Enabled = v341.role == "lobby" and v341.head ~= nil and not a9.HudHidden
                    end

                    paintQueue(v341)
                end
            end
        )

        local filterDescendantsInstances = {}
        local v343 = 0

        ui.Every(
            parent,
            0.2,
            function()
                --[[
                  line: 1099
                  upvalues:
                    v343 (ref,  index: 1)
                    players (copy, index: 2)
                    localPlayer (copy, index: 3)
                    v262 (ref,  index: 4)
                    v21 (copy, index: 5)
                    workspace (copy, index: 6)
                    attach (copy, index: 7)
                    state (copy, index: 8)
                    filterDescendantsInstances (copy, index: 9)
                    raycastParams (copy, index: 10)
                    Combat (copy, index: 11)
                    setFaded (copy, index: 12)
                    v153 (copy, index: 13)
                    refreshActive (copy, index: 14)
                    alive (copy, index: 15)
                ]]
                local timestamp = os.clock()

                if v343 <= timestamp then
                    v343 = timestamp + 1

                    for _, player in players:GetPlayers() do
                        if const character = player.Character then
                            if player == localPlayer and not v262 then
                                continue
                            end

                            if not v21[character] and character:IsDescendantOf(workspace) then
                                attach(character)
                            end
                        end
                    end
                end

                if not state.SeesMatch() then
                    return
                end

                local camera = workspace.CurrentCamera
                if not camera then
                    return
                end

                local position = camera.CFrame.Position
                local head = localPlayer.Character and localPlayer.Character:FindFirstChild("Head")
                local v351 = if head and head:IsA("BasePart") and not state.Watching() then head.Position else nil
                local v352 = false

                for v353, v354 in v21 do
                    if v354.role == "enemy" or v354.role == "ally" then
                        local v355
                        local visibleLos = false
                        local smoked = false
                        local head2 = v354.head
                        local v359 = v354.role ~= "enemy" and 450 or 200

                        if head2 and alive(v354) then
                            local direction = head2.Position - position

                            if direction.Magnitude <= v359 then
                                table.clear(filterDescendantsInstances)
                                table.insert(filterDescendantsInstances, v353)

                                if localPlayer.Character then
                                    table.insert(filterDescendantsInstances, localPlayer.Character)
                                end

                                if const fx = workspace:FindFirstChild("FX") then
                                    table.insert(filterDescendantsInstances, fx)
                                end

                                if const projectiles = workspace:FindFirstChild("Projectiles") then
                                    table.insert(filterDescendantsInstances, projectiles)
                                end

                                raycastParams.FilterDescendantsInstances = filterDescendantsInstances
                                visibleLos = workspace:Raycast(position, direction, raycastParams) == nil
                            end

                            if v354.role == "enemy" then
                                smoked = Combat.SmokeBlocks(position, head2.Position)
                                    or v351 ~= nil and Combat.SmokeBlocks(v351, head2.Position)
                                visibleLos = visibleLos and not smoked
                            end
                        end

                        if smoked ~= v354.smoked then
                            v354.smoked = smoked
                            v352 = true
                        end

                        if v354.role == "ally" and v354.flat then
                            setFaded(v354.flat, not visibleLos)
                            v355 = v352
                        else
                            v355 = visibleLos ~= v354.visibleLOS or v352
                        end

                        v354.visibleLOS = visibleLos
                        v352 = v355
                    end

                    local v363 = v354.head ~= nil
                        and alive(v354)
                        and (v354.role == "ally" or v354.role == "enemy" and v354.visibleLOS)

                    if v363 == v354.listed or v363 and not (#v153 < 12) then
                        local v364 = v354.outline ~= nil
                        local v365 = false

                        if v354.role == "enemy" then
                            local v366 = alive(v354)
                            v365 = v366 and v354.head ~= nil and not v354.smoked
                        end

                        if v364 ~= v365 then
                            v352 = true
                        end
                    else
                        v352 = true
                    end
                end

                if v352 then
                    refreshActive()
                end
            end
        )

        a9.Debug.plateSelf = function(a367)
            --[[
              line: 1178
              upvalues:
                v262 (ref,  index: 1)
                localPlayer (copy, index: 2)
                watchPlayer (copy, index: 3)
                v21 (copy, index: 4)
                detach (copy, index: 5)
                paintSelf (copy, index: 6)
            ]]
            v262 = a367 == true
            local character = localPlayer.Character

            if v262 then
                watchPlayer(localPlayer)
            elseif character and v21[character] then
                detach(character)
            end

            paintSelf()

            return true
        end

        a9.Debug.plates = function()
            --[[
              line: 1190
              upvalues:
                v153 (copy, index: 1)
                v21 (copy, index: 2)
                players (copy, index: 3)
                renderSteppedConnection (ref,  index: 4)
                a9 (copy, index: 5)
                alive (copy, index: 6)
            ]]
            local v369 = {}

            for _, v371 in v153 do
                v369[v371] = true
            end

            local plates = {}

            for character, v374 in v21 do
                local v375 = {}
                local v376 = character:GetAttribute("DisplayName")

                if type(v376) ~= "string" or v376 == "" then
                    v376 = if const player = players:GetPlayerFromCharacter(character) then player.DisplayName else character.Name
                end

                v375.name = v376
                v375.role = v374.role
                v375.head = v374.head ~= nil
                local alive2 = alive(v374)
                v375.alive = alive2
                v375.hp = not v374.hum and -1 or math.floor(v374.hum.Health)
                v375.los = v374.visibleLOS
                v375.smoked = v374.smoked
                v375.active = v369[v374] == true
                v375.visible = v374.flat ~= nil and v374.flat.frame.Visible
                v375.onScreen = v374.onScreen
                v375.parent = not character.Parent and "nil" or character.Parent.Name
                table.insert(plates, v375)
            end

            local v379 = {plates = plates}
            local render = renderSteppedConnection ~= nil
            v379.render = render
            v379.hudHidden = a9.HudHidden == true

            return v379
        end
    end)
}