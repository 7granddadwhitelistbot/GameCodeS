local players = game:GetService("Players")
local Combat = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Combat"))
local tweenService = game:GetService("TweenService")
local collectionService = game:GetService("CollectionService")
local workspace = game:GetService("Workspace")
local runService = game:GetService("RunService")
local Tribes = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Tribes"))
local RankArt = require(script.Parent.Parent.RankArt)
local HudColors = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("HudColors"))

return {
    Init = (function(a10)
        --[[
          name: Init
          line: 62
          upvalues:
            players (copy, index: 1)
            Tribes (copy, index: 2)
            collectionService (copy, index: 3)
            RankArt (copy, index: 4)
            tweenService (copy, index: 5)
            HudColors (copy, index: 6)
            workspace (copy, index: 7)
            runService (copy, index: 8)
            Combat (copy, index: 9)
        ]]
        local ui = a10.UI
        local theme = a10.Theme
        local state = a10.State
        local colors = theme.Colors
        local fonts = theme.Fonts
        local localPlayer = players.LocalPlayer
        local textColor3 = Color3.fromRGB(226, 222, 212)
        local backgroundColor3 = theme.Lighten(colors.Ally, 0.1)
        local v19 = theme.Lighten(colors.Enemy, 0.05)
        local parent = ui.new("ScreenGui", {Name = "TR_Nameplates", ResetOnSpawn = false, DisplayOrder = 0, Parent = a10.PlayerGui})
        local parent2 = ui.new("ScreenGui", {Name = "TR_Plates", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = a10.PlayerGui})
        parent2.ScreenInsets = Enum.ScreenInsets.None
        local v22 = {}
        local raycastParams = RaycastParams.new()
        raycastParams.FilterType = Enum.RaycastFilterType.Exclude
        raycastParams.IgnoreWater = true

        local function modelName(character: Model)
            --[[
              name: modelName
              line: 126
              upvalues:
                players (copy, index: 1)
            ]]
            local displayName = character:GetAttribute("DisplayName")

            return if type(displayName) == "string" and displayName ~= "" then displayName elseif const player = players:GetPlayerFromCharacter(character) then player.DisplayName else character.Name
        end

        local function escape(text: string)
            --[[
              name: escape
              line: 135
            ]]
            return (string.gsub(string.gsub(string.gsub(text, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"))
        end

        local function levelOf(character)
            --[[
              name: levelOf
              line: 141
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
              line: 150
              upvalues:
                levelOf (copy, index: 1)
            ]]
            return if const v36 = levelOf(character) then (string.format("<font color=\"%s\">[%d]</font> ", "#AEB5C2", v36)) else ""
        end

        local function tribeOf(character)
            --[[
              name: tribeOf
              line: 157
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

        local function tribePrefix(character: Model, a46)
            --[[
              name: tribePrefix
              line: 170
              upvalues:
                tribeOf (copy, index: 1)
                Tribes (copy, index: 2)
            ]]
            local text, v48 = tribeOf(character)
            if not text then
                return ""
            end

            if not a46 then
                return "[" .. text .. "] "
            end

            return string.format("<font color=\"#%s\">[%s]</font> ", Tribes.TextColor(v48):ToHex(), (string.gsub(string.gsub(string.gsub(text, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")))
        end

        local function isFighterTagged(instance: Instance)
            --[[
              name: isFighterTagged
              line: 181
              upvalues:
                collectionService (copy, index: 1)
            ]]
            return collectionService:HasTag(instance, "Combatant") or collectionService:HasTag(instance, "Bot")
        end

        local function roleOf(character)
            --[[
              name: roleOf
              line: 185
              upvalues:
                state (copy, index: 1)
                players (copy, index: 2)
            ]]
            if not state.SeesMatch() then
                local matchId = character:GetAttribute("MatchId")
                local v54 = type(matchId) == "string" and matchId ~= ""

                if players:GetPlayerFromCharacter(character) and not v54 then
                    return "lobby"
                end

                return "none"
            end

            local v55 = state.SeenMatchId()
            local matchId = character:GetAttribute("MatchId")

            if type(v55) == "string" and v55 ~= "" and type(matchId) == "string" and matchId ~= "" and matchId ~= v55 then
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

        local function ensureBillboard(a60)
            --[[
              name: ensureBillboard
              line: 209
              upvalues:
                ui (copy, index: 1)
                parent (copy, index: 2)
                players (copy, index: 3)
                fonts (copy, index: 4)
                textColor3 (copy, index: 5)
                colors (copy, index: 6)
            ]]
            local v61

            if a60.bb then
                return
            end

            local ui2 = ui.new("BillboardGui", {Name = "Plate", StudsOffsetWorldSpace = Vector3.new(0, 1.899999976158142, 0), LightInfluence = 0, AlwaysOnTop = false, MaxDistance = 90, ResetOnSpawn = false, Active = false, Enabled = false, Size = UDim2.new(5.5, 104, 0.6, 12), Parent = parent})
            local newUi = ui.new
            local v64 = {Name = "PlayerName", AutoLocalize = false, RichText = true, TextScaled = true, Size = UDim2.fromScale(1, 1)}
            local v65 = a60.model
            local displayName = v65:GetAttribute("DisplayName")

            if type(displayName) == "string" and displayName ~= "" then
                v61 = displayName
            else
                v61 = if const player = players:GetPlayerFromCharacter(v65) then player.DisplayName else v65.Name
            end

            v64.Text = v61
            v64.FontFace = fonts.Heavy
            v64.TextColor3 = textColor3
            v64.TextTruncate = Enum.TextTruncate.AtEnd
            v64.Parent = ui2
            local ui3 = newUi("TextLabel", v64)
            ui.new("UITextSizeConstraint", {MaxTextSize = 20, MinTextSize = 9, Parent = ui3})
            ui.TextStroke(colors.Void, 1.6, 0.15).Parent = ui3
            local bbRank = ui.new("Frame", {Name = "RankEmblem", BackgroundTransparency = 1, Visible = false, AnchorPoint = Vector2.new(1, 0.5), Parent = ui2})

            local function place()
                --[[
                  name: place
                  line: 247
                  upvalues:
                    ui3 (copy, index: 1)
                    bbRank (copy, index: 2)
                ]]
                local textBounds = ui3.TextBounds
                local v72 = math.max(10, (math.floor(textBounds.Y * 1.3)))
                bbRank.Size = UDim2.fromOffset(v72, v72)
                bbRank.Position = UDim2.new(0.5, -math.floor(textBounds.X / 2) - 2, 0.5, 0)
            end

            ui3:GetPropertyChangedSignal("TextBounds"):Connect(place)
            place()
            a60.bb = ui2
            a60.bbName = ui3
            a60.bbRank = bbRank
        end

        local function paintRank(a74)
            --[[
              name: paintRank
              line: 260
              upvalues:
                players (copy, index: 1)
                RankArt (copy, index: 2)
            ]]
            local bbRank = a74.bbRank
            if not bbRank then
                return
            end

            local v76 = players:GetPlayerFromCharacter(a74.model)
            if v76 then
                local v77 = false
                v76 = if v76 ~= players.LocalPlayer then v76:GetAttribute("Trophies") else v77
            end

            if type(v76) ~= "number" then
                bbRank.Visible = false
                return
            end

            RankArt.SetEmblem(bbRank, RankArt.Ranks.RankOf(v76))

            for _, child in bbRank:GetChildren() do
                if child:IsA("GuiObject") then
                    child.ZIndex = 2
                end
            end

            bbRank.Visible = true
        end

        local function playerOf(a81)
            --[[
              name: playerOf
              line: 281
              upvalues:
                players (copy, index: 1)
            ]]
            return players:GetPlayerFromCharacter(a81.model)
        end

        local function lobbyName(a83)
            --[[
              name: lobbyName
              line: 285
              upvalues:
                levelOf (copy, index: 1)
                tribeOf (copy, index: 2)
                Tribes (copy, index: 3)
                players (copy, index: 4)
            ]]
            local v84
            local v86 = if const v85 = levelOf(a83.model) then string.format("<font color=\"%s\">[%d]</font> ", "#AEB5C2", v85) else ""
            local text, v88 = tribeOf(a83.model)
            local v89 = not text and ""
                or string.format("<font color=\"#%s\">[%s]</font> ", Tribes.TextColor(v88):ToHex(), (string.gsub(string.gsub(string.gsub(text, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")))
            local v90 = a83.model
            local displayName = v90:GetAttribute("DisplayName")

            if type(displayName) == "string" and displayName ~= "" then
                v84 = displayName
            else
                v84 = if const player = players:GetPlayerFromCharacter(v90) then player.DisplayName else v90.Name
            end

            local v93 = v86 .. v89 .. string.gsub(string.gsub(string.gsub(v84, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")
            local player = players:GetPlayerFromCharacter(a83.model)
            local streak = player and player:GetAttribute("Streak")

            if type(streak) == "number" then
                if 2 <= streak then
                    return string.format("%s  <font color=\"#FFA24A\">🔥 %d</font>", v93, (math.floor(streak)))
                end
            end

            return v93
        end

        local function paintQueue(a97)
            --[[
              name: paintQueue
              line: 294
              upvalues:
                players (copy, index: 1)
                a10 (copy, index: 2)
                ui (copy, index: 3)
                parent (copy, index: 4)
                colors (copy, index: 5)
                theme (copy, index: 6)
                tweenService (copy, index: 7)
                fonts (copy, index: 8)
            ]]
            local player = players:GetPlayerFromCharacter(a97.model)

            if player == nil
                or player:GetAttribute("Queued") ~= true
                or a97.role ~= "lobby"
                or a97.head == nil
                or a10.HudHidden
            then
                if a97.queueBB then
                    a97.queueBB.Enabled = false
                end

                return
            end

            local text
            local queueFound = player:GetAttribute("QueueFound") == true
            local v101 = a97.queueBB
            if not v101 then
                v101 = ui.new("BillboardGui", {Name = "QueueTag", StudsOffsetWorldSpace = Vector3.new(0, 3.049999952316284, 0), LightInfluence = 0, AlwaysOnTop = false, MaxDistance = 90, ResetOnSpawn = false, Active = false, Size = UDim2.new(2.9, 36, 0.5, 9), Parent = parent})
                local parent2 = ui.new("Frame", {Name = "Pill", Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, (ui.Corner(theme.Radius.Pill)), Parent = v101})
                ui.new("UIStroke", {Name = "Rim", Thickness = 1.5, Transparency = 0.2, Color = colors.Accent, Parent = parent2})
                ui.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0.04, 0), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent2})
                local newUi = ui.new
                local v104 = {Name = "Dot", Size = UDim2.fromScale(0.34, 0.34), SizeConstraint = Enum.SizeConstraint.RelativeYY, BackgroundColor3 = colors.Accent, LayoutOrder = 1, (ui.Corner(theme.Radius.Pill))}
                v104.Parent = parent2
                local propertyTable = {BackgroundTransparency = 0.75}
                tweenService:Create(newUi("Frame", v104), TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), propertyTable):Play()
                local parent3 = ui.new("TextLabel", {Name = "Label", Text = "IN QUEUE", TextScaled = true, LayoutOrder = 2, Size = UDim2.fromScale(0.72, 0.62), FontFace = fonts.Heavy, TextColor3 = colors.Text, Parent = parent2})
                ui.new("UITextSizeConstraint", {MaxTextSize = 15, MinTextSize = 7, Parent = parent3})
                a97.queueBB = v101
            end

            local pill = v101:FindFirstChild("Pill")
            local v108 = if queueFound then colors.Success else colors.Accent
            pill:FindFirstChild("Dot").BackgroundColor3 = v108
            pill:FindFirstChild("Rim").Color = v108
            local label = pill:FindFirstChild("Label")

            if queueFound then
                text = "MATCH FOUND"
            else
                text = "IN QUEUE"
            end

            label.Text = text
            label.TextColor3 = if queueFound then colors.Success else colors.Text
            v101.Adornee = a97.head
            v101.Enabled = true
        end

        local function ensureFlat(a111)
            --[[
              name: ensureFlat
              line: 372
              upvalues:
                ui (copy, index: 1)
                parent2 (copy, index: 2)
                fonts (copy, index: 3)
                colors (copy, index: 4)
                backgroundColor3 (copy, index: 5)
            ]]
            if a111.flat then
                return a111.flat
            end

            local ui2 = ui.new("Frame", {Name = "Plate", Visible = false, AnchorPoint = Vector2.new(0.5, 1), Size = UDim2.fromOffset(220, 38), Parent = parent2})
            local scale = ui.new("UIScale", {Parent = ui2})
            local ui3 = ui.new("Frame", {Name = "NameRow", Size = UDim2.new(1, 0, 0, 22), (ui.List(Enum.FillDirection.Horizontal, 5, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)), Parent = ui2})
            local ui4 = ui.new("TextLabel", {Name = "Level", Text = "", TextSize = 19, LayoutOrder = 1, Visible = false, Size = UDim2.fromOffset(0, 22), AutomaticSize = Enum.AutomaticSize.X, FontFace = fonts.Heavy, TextColor3 = Color3.fromHex("#AEB5C2"), Parent = ui3})
            local levelStroke = ui.TextStroke(colors.Void, 1.8, 0.1)
            levelStroke.Parent = ui4
            local newUi = ui.new
            local v118 = ui.new
            local v119 = {MaxSize = Vector2.new(168, 22)}
            local ui5 = newUi("TextLabel", {Name = "PlayerName", AutoLocalize = false, Size = UDim2.fromOffset(0, 22), AutomaticSize = Enum.AutomaticSize.X, Text = "", FontFace = fonts.Heavy, TextSize = 19, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 2, (v118("UISizeConstraint", v119)), Parent = ui3})
            local nameStroke = ui.TextStroke(colors.Void, 1.8, 0.1)
            nameStroke.Parent = ui5
            local ui6 = ui.new("Frame", {Name = "Bar", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -4), Size = UDim2.fromOffset(96, 8), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.3, (ui.Corner(4)), Parent = ui2})
            v118 = ui.new("Frame", {Name = "Fill", Size = UDim2.fromScale(1, 1), BackgroundColor3 = backgroundColor3, (ui.Corner(4)), Parent = ui6})
            local ui7 = ui.new("Frame", {Name = "Armor", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -13), Size = UDim2.fromOffset(96, 4), BackgroundColor3 = colors.Void, BackgroundTransparency = 0.4, Visible = false, (ui.Corner(2)), Parent = ui2})
            local armorFill = ui.new("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = colors.Armor, (ui.Corner(2)), Parent = ui7})
            local ui8 = ui.new("Frame", {Name = "Chevron", ClipsDescendants = true, Visible = false, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -15), Size = UDim2.fromOffset(18, 12), Parent = ui2})
            ui.new("Frame", {Name = "Tri", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromOffset(15, 15), Rotation = 45, BackgroundColor3 = backgroundColor3, (ui.Stroke(colors.Void, 1.5, 0.2)), Parent = ui8})
            local flat = {bucket = 0, mode = "full", faded = false, frame = ui2, scale = scale, row = ui3, level = ui4, levelStroke = levelStroke, name = ui5, nameStroke = nameStroke, barBg = ui6, fill = v118, chevron = ui8, armorBg = ui7, armorFill = armorFill}
            a111.flat = flat

            return flat
        end

        local function paintArmor(a128)
            --[[
              name: paintArmor
              line: 481
            ]]
            local flat = a128.flat
            if not flat then
                return
            end

            local maxArmor = a128.model:GetAttribute("MaxArmor")
            local armor = a128.model:GetAttribute("Armor")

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

        local function healthFrac(a133)
            --[[
              name: healthFrac
              line: 496
            ]]
            local hum = a133.hum
            if not hum then
                return 1
            end

            if 0 < hum.MaxHealth then
                return (math.clamp(hum.Health / hum.MaxHealth, 0, 1))
            end

            return 0
        end

        local function alive(a136)
            --[[
              name: alive
              line: 504
            ]]
            return (a136.hum == nil) or (0 < a136.hum.Health)
        end

        local function setFaded(faded2, faded: boolean)
            --[[
              name: setFaded
              line: 509
            ]]
            if faded2.faded == faded then
                return
            end

            faded2.faded = faded
            local v140 = faded and 0.4 or 0
            faded2.name.TextTransparency = v140
            faded2.nameStroke.Transparency = faded and 0.5 or 0.1
            faded2.level.TextTransparency = v140
            faded2.levelStroke.Transparency = faded and 0.5 or 0.1
            faded2.fill.BackgroundTransparency = v140
            faded2.barBg.BackgroundTransparency = faded and 0.6 or 0.3
            faded2.chevron:FindFirstChild("Tri").BackgroundTransparency = v140
        end

        local function setMode(mode2, mode)
            --[[
              name: setMode
              line: 525
            ]]
            if mode2.mode == mode then
                return
            end

            mode2.mode = mode
            mode2.row.Visible = mode == "full"
            mode2.chevron.Visible = mode == "far"
        end

        local v144 = setmetatable({}, {__mode = "k"})

        local function outlineColor()
            --[[
              name: outlineColor
              line: 543
              upvalues:
                localPlayer (copy, index: 1)
                colors (copy, index: 2)
                HudColors (copy, index: 3)
            ]]
            local outlineColor = localPlayer:GetAttribute("OutlineColor")

            if type(outlineColor) == "number" and not (outlineColor < 1) then
                return HudColors.Pick(HudColors.OUTLINE, outlineColor).color
            end

            return colors.Enemy
        end

        local function paintOutline(a148)
            --[[
              name: paintOutline
              line: 550
              upvalues:
                v144 (copy, index: 1)
                colors (copy, index: 2)
                localPlayer (copy, index: 3)
                HudColors (copy, index: 4)
            ]]
            local v149
            local outline = a148.outline
            if not outline then
                return
            end

            local gunFinal = a148.model:GetAttribute("GunFinal") == true
            local v152 = gunFinal and os.clock() < (v144[a148.model] or 0)

            if gunFinal then
                v149 = colors.Gold
            else
                local outlineColor = localPlayer:GetAttribute("OutlineColor")

                if type(outlineColor) ~= "number" or outlineColor < 1 then
                    v149 = colors.Enemy
                else
                    v149 = HudColors.Pick(HudColors.OUTLINE, outlineColor).color
                end
            end

            outline.OutlineColor = v149
            outline.OutlineTransparency = gunFinal and 0.05 or 0.35
            outline.DepthMode = if v152 then Enum.HighlightDepthMode.AlwaysOnTop else Enum.HighlightDepthMode.Occluded
        end

        local function setOutline(outline, a156: boolean)
            --[[
              name: setOutline
              line: 562
              upvalues:
                localPlayer (copy, index: 1)
                colors (copy, index: 2)
                HudColors (copy, index: 3)
                paintOutline (copy, index: 4)
            ]]
            local trEnemyOutline
            local v158
            local v159, v160 = false, false

            if a156 and not outline.outline then
                trEnemyOutline = Instance.new("Highlight")
                trEnemyOutline.Name = "TR_EnemyOutline"
                trEnemyOutline.Adornee = outline.model
                trEnemyOutline.DepthMode = Enum.HighlightDepthMode.Occluded
                trEnemyOutline.FillTransparency = 1
                trEnemyOutline.OutlineTransparency = 0.35
                local outlineColor = localPlayer:GetAttribute("OutlineColor")

                if type(outlineColor) ~= "number" then
                    v159 = true
                elseif not (outlineColor < 1) then
                    v158 = HudColors.Pick(HudColors.OUTLINE, outlineColor).color
                    v160 = true
                else
                    v159 = true
                end
            end

            if v159 then
                v158 = colors.Enemy
                v160 = true
            end

            if v160 then
                trEnemyOutline.OutlineColor = v158
                trEnemyOutline.Parent = outline.model
                outline.outline = trEnemyOutline
                paintOutline(outline)

                return
            end

            if not a156 and outline.outline then
                outline.outline:Destroy()
                outline.outline = nil
            end
        end

        localPlayer:GetAttributeChangedSignal("OutlineColor"):Connect(
            function()
                --[[
                  line: 579
                  upvalues:
                    v22 (copy, index: 1)
                    paintOutline (copy, index: 2)
                ]]
                for _, v163 in v22 do
                    paintOutline(v163)
                end
            end
        )

        local v164 = {}
        local values = table.create(12, 0)
        local values2 = table.create(12, 0)
        local values3 = table.create(12, 0)
        local values4 = table.create(12, 0)

        local function byDistance(left, right)
            --[[
              name: byDistance
              line: 591
            ]]
            return left.dist < right.dist
        end

        local function overlaps(endIndex: number, a174, a175, a176, a177)
            --[[
              name: overlaps
              line: 594
              upvalues:
                values (copy, index: 1)
                values3 (copy, index: 2)
                values2 (copy, index: 3)
                values4 (copy, index: 4)
            ]]
            for valueKey = 1, endIndex do
                if a174 < values[valueKey] + values3[valueKey] then
                    local v179 = a174 + a176

                    if values[valueKey] < v179 and a175 < values2[valueKey] + values4[valueKey] then
                        local v180 = a175 + a177

                        if values2[valueKey] < v180 then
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
              line: 604
              upvalues:
                workspace (copy, index: 1)
                a10 (copy, index: 2)
                v164 (copy, index: 3)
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
            local hudHidden = a10.HudHidden

            for _, v187 in v164 do
                local head = v187.head
                v187.onScreen = false

                if head and v187.flat then
                    local worldPoint = head.Position + Vector3.new(0, 1.899999976158142, 0)
                    v187.dist = (worldPoint - position).Magnitude
                    local v190, v191 = camera:WorldToViewportPoint(worldPoint)
                    local v192 = v187.role ~= "ally" and 200 or 450
                    v187.onScreen = v191 and 0 < v190.Z and v187.dist <= v192 and not hudHidden
                    v187.sx, v187.sy = v190.X, v190.Y
                    continue
                end

                v187.dist = math.huge
            end

            table.sort(v164, byDistance)
            local v193 = 0
            local v194 = 0
            local v195 = -1
            local scoreboard = a10.Scoreboard

            if scoreboard and scoreboard.Parent and 0 < scoreboard.AbsoluteSize.X then
                local parent = scoreboard.Parent

                if parent.Visible then
                    v193 = scoreboard.AbsolutePosition.X - 8
                    v194 = scoreboard.AbsolutePosition.X + scoreboard.AbsoluteSize.X + 8
                    v195 = scoreboard.AbsolutePosition.Y + scoreboard.AbsoluteSize.Y + 6
                end
            end

            local writeIndex = 0
            local scale = ui.Scale
            local v200 = ui.Compact and 1.3 or 1
            local v201 = scale * v200

            for _, v203 in v164 do
                if const flat = v203.flat then
                    if v203.onScreen then
                        local v205, v206
                        local bucket = v203.dist < 35 and 1 or v203.dist < 90 and 2 or 3

                        if bucket ~= flat.bucket then
                            flat.bucket = bucket
                            flat.scale.Scale = v201 * ((bucket ~= 1 and (bucket ~= 2 and 0.72 or 0.85)) or 1)
                        end

                        local scale2 = flat.scale.Scale
                        local mode = v203.role == "ally" and 60 < v203.dist and "far" or "full"
                        local v210 = ((mode ~= "full" and (mode ~= "far" and 14 or 26)) or 38) * scale2

                        if mode == "full" then
                            v205 = 150
                            v206 = v203
                        else
                            v205 = 100
                            v206 = v203
                        end

                        local v211 = v205 * scale2
                        local v212 = v206.sx - v211 / 2
                        local v213 = v206.sy
                        local count = 0

                        while count < 2 and overlaps(writeIndex, v212, v213 - v210, v211, v210) do
                            v213 -= v210 + 2
                            count += 1
                        end

                        if overlaps(writeIndex, v212, v213 - v210, v211, v210) then
                            mode = "bar"
                            v210 = 14 * scale2
                        end

                        if 0 < v195 and v193 < v206.sx and v206.sx < v194 and v213 - v210 < v195 then
                            v213 = v195 + v210
                        end

                        if writeIndex < 12 then
                            writeIndex += 1
                            values[writeIndex], values2[writeIndex] = v212, v213 - v210
                            values3[writeIndex] = v211
                            values4[writeIndex] = v210
                        end

                        if flat.mode ~= mode then
                            flat.mode = mode
                            flat.row.Visible = mode == "full"
                            flat.chevron.Visible = mode == "far"
                        end

                        flat.frame.Position = UDim2.fromOffset(math.floor(v206.sx + 0.5), (math.floor(v213 + 0.5)))
                        flat.frame.Visible = true
                    else
                        flat.frame.Visible = false
                    end
                end
            end
        end

        local function wantsPlate(a216)
            --[[
              name: wantsPlate
              line: 681
            ]]
            local v217 = false

            if a216.head ~= nil then
                v217 = a216.hum == nil or 0 < a216.hum.Health
                return v217 and (a216.role == "ally" or a216.role == "enemy" and a216.visibleLOS)
            end

            return v217
        end

        local function wantsOutline(a219)
            --[[
              name: wantsOutline
              line: 684
            ]]
            local v220 = false

            if a219.role == "enemy" then
                v220 = a219.hum == nil or 0 < a219.hum.Health
                return v220 and a219.head ~= nil and not a219.smoked
            end

            return v220
        end

        local function refreshActive()
            --[[
              name: refreshActive
              line: 687
              upvalues:
                v164 (copy, index: 1)
                v22 (copy, index: 2)
                setOutline (copy, index: 3)
                renderSteppedConnection (ref,  index: 4)
                runService (copy, index: 5)
                step (copy, index: 6)
                alive (copy, index: 7)
            ]]
            table.clear(v164)

            for _, outline in v22 do
                local v224 = outline.head ~= nil
                    and alive(outline)
                    and (outline.role == "ally" or outline.role == "enemy" and outline.visibleLOS)
                v224 = v224 and #v164 < 12
                outline.listed = v224

                if v224 then
                    table.insert(v164, outline)
                elseif outline.flat then
                    outline.flat.frame.Visible = false
                end

                local v225 = outline.role == "enemy"
                    and alive(outline)
                    and outline.head ~= nil
                    and not outline.smoked
                setOutline(outline, v225)
            end

            if 0 < #v164 and not renderSteppedConnection then
                renderSteppedConnection = runService.RenderStepped:Connect(step)
                return
            end

            if #v164 == 0 and renderSteppedConnection then
                renderSteppedConnection:Disconnect()
                renderSteppedConnection = nil
            end
        end

        ui.ScaleChanged:Connect(
            function()
                --[[
                  line: 706
                  upvalues:
                    v22 (copy, index: 1)
                ]]
                for _, v227 in v22 do
                    if v227.flat then
                        v227.flat.bucket = 0
                    end
                end
            end
        )

        local function paint(a229)
            --[[
              name: paint
              line: 714
              upvalues:
                ensureFlat (copy, index: 1)
                backgroundColor3 (copy, index: 2)
                v19 (copy, index: 3)
                levelOf (copy, index: 4)
                tribeOf (copy, index: 5)
                players (copy, index: 6)
                paintArmor (copy, index: 7)
                a10 (copy, index: 8)
                ensureBillboard (copy, index: 9)
                lobbyName (copy, index: 10)
                paintRank (copy, index: 11)
                paintQueue (copy, index: 12)
                refreshActive (copy, index: 13)
            ]]
            local role = a229.role

            if role == "ally" or role == "enemy" then
                local v231 = ensureFlat(a229)
                local v232 = if role == "ally" then backgroundColor3 else v19
                local v233 = levelOf(a229.model)
                v231.level.Text = not v233 and "" or string.format("[%d]", v233)
                local v234
                local v235
                v231.level.Visible = v233 ~= nil
                local name = v231.name
                local v238 = if const v237 = tribeOf(a229.model) then "[" .. v237 .. "] " else ""
                local v239 = a229.model
                local displayName = v239:GetAttribute("DisplayName")

                if type(displayName) == "string" and displayName ~= "" then
                    v234 = displayName
                else
                    v234 = if const player = players:GetPlayerFromCharacter(v239) then player.DisplayName else v239.Name
                end

                name.Text = v238 .. v234
                v231.name.TextColor3 = v232
                v231.fill.BackgroundColor3 = v232
                local fill = v231.fill
                local udim2FromScale = UDim2.fromScale
                v235 = if const hum = a229.hum then not (0 < hum.MaxHealth) and 0
                    or math.clamp(hum.Health / hum.MaxHealth, 0, 1) else 1
                fill.Size = udim2FromScale(v235, 1)
                v231.chevron:FindFirstChild("Tri").BackgroundColor3 = v232
                paintArmor(a229)

                if role == "enemy" and v231.faded ~= false then
                    v231.faded = false
                    v231.name.TextTransparency = 0
                    v231.nameStroke.Transparency = 0.1
                    v231.level.TextTransparency = 0
                    v231.levelStroke.Transparency = 0.1
                    v231.fill.BackgroundTransparency = 0
                    v231.barBg.BackgroundTransparency = 0.3
                    v231.chevron:FindFirstChild("Tri").BackgroundTransparency = 0
                end
            end

            if a229.bb then
                a229.bb.Enabled = role == "lobby" and a229.head ~= nil and not a10.HudHidden
            elseif role == "lobby" then
                ensureBillboard(a229)
                a229.bb.Enabled = a229.head ~= nil and not a10.HudHidden
            end

            if a229.bb and a229.head then
                a229.bb.Adornee = a229.head
                a229.bbName.Text = lobbyName(a229)
                paintRank(a229)
            end

            paintQueue(a229)
            refreshActive()
        end

        local function setHealth(health)
            --[[
              name: setHealth
              line: 747
              upvalues:
                refreshActive (copy, index: 1)
                alive (copy, index: 2)
            ]]
            if health.flat then
                local v247
                local fill = health.flat.fill
                local udim2FromScale = UDim2.fromScale
                v247 = if const hum = health.hum then not (0 < hum.MaxHealth) and 0
                    or math.clamp(hum.Health / hum.MaxHealth, 0, 1) else 1
                fill.Size = udim2FromScale(v247, 1)
            end

            local wasAlive = alive(health)

            if wasAlive ~= health.wasAlive then
                health.wasAlive = wasAlive
                refreshActive()
            end
        end

        local function detach(a253)
            --[[
              name: detach
              line: 760
              upvalues:
                v22 (copy, index: 1)
                refreshActive (copy, index: 2)
            ]]
            local v254 = v22[a253]
            if not v254 then
                return
            end

            v22[a253] = nil

            for _, conn in v254.conns do
                conn:Disconnect()
            end

            if v254.outline then
                v254.outline:Destroy()
                v254.outline = nil
            end

            if v254.bb then
                v254.bb:Destroy()
            end

            if v254.queueBB then
                v254.queueBB:Destroy()
            end

            if v254.flat then
                v254.flat.frame:Destroy()
            end

            refreshActive()
        end

        local function hookHead(a258)
            --[[
              name: hookHead
              line: 782
              upvalues:
                paint (copy, index: 1)
            ]]
            local head = a258.model:FindFirstChild("Head")
            a258.head = if head and head:IsA("BasePart") then head else nil
            paint(a258)
        end

        local function hookHumanoid(a261, hum)
            --[[
              name: hookHumanoid
              line: 788
              upvalues:
                refreshActive (copy, index: 1)
                alive (copy, index: 2)
            ]]
            a261.hum = hum
            pcall(
                function()
                    --[[
                      line: 790
                      upvalues:
                        hum (copy, index: 1)
                    ]]
                    hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                end
            )

            table.insert(
                a261.conns,
                hum.HealthChanged:Connect(
                    function()
                        --[[
                          line: 793
                          upvalues:
                            a261 (copy, index: 1)
                            refreshActive (copy, index: 2)
                        ]]
                        if a261.flat then
                            local v263
                            local fill = a261.flat.fill
                            local udim2FromScale = UDim2.fromScale
                            v263 = if const hum = a261.hum then not (0 < hum.MaxHealth) and 0
                                or math.clamp(hum.Health / hum.MaxHealth, 0, 1) else 1
                            fill.Size = udim2FromScale(v263, 1)
                        end

                        local wasAlive = a261.hum == nil or 0 < a261.hum.Health

                        if wasAlive ~= a261.wasAlive then
                            a261.wasAlive = wasAlive
                            refreshActive()
                        end
                    end
                )
            )

            if a261.flat then
                local v268
                local fill = a261.flat.fill
                local udim2FromScale = UDim2.fromScale
                v268 = if const hum2 = a261.hum then not (0 < hum2.MaxHealth) and 0
                    or math.clamp(hum2.Health / hum2.MaxHealth, 0, 1) else 1
                fill.Size = udim2FromScale(v268, 1)
            end

            local wasAlive = alive(a261)

            if wasAlive ~= a261.wasAlive then
                a261.wasAlive = wasAlive
                refreshActive()
            end
        end

        local v273 = false

        local function attach(model)
            --[[
              name: attach
              line: 800
              upvalues:
                v22 (copy, index: 1)
                localPlayer (copy, index: 2)
                v273 (ref,  index: 3)
                roleOf (copy, index: 4)
                hookHumanoid (copy, index: 5)
                paint (copy, index: 6)
                v144 (copy, index: 7)
                paintOutline (copy, index: 8)
                paintArmor (copy, index: 9)
                detach (copy, index: 10)
            ]]
            if not v22[model] then
                if model ~= localPlayer.Character or v273 then
                    local head
                    local v277 = {head = nil, bb = nil, bbName = nil, bbRank = nil, queueBB = nil, flat = nil, hum = nil, visibleLOS = false, wasAlive = true, listed = false, smoked = false, outline = nil, sx = 0, sy = 0, dist = 0, onScreen = false, model = model, conns = {}, role = roleOf(model)}
                    v22[model] = v277

                    if const humanoid = model:FindFirstChildOfClass("Humanoid") then
                        hookHumanoid(v277, humanoid)
                    end

                    table.insert(
                        v277.conns,
                        model.ChildAdded:Connect(
                            function(hum)
                                --[[
                                  line: 830
                                  upvalues:
                                    v277 (copy, index: 1)
                                    paint (copy, index: 2)
                                    hookHumanoid (copy, index: 3)
                                ]]
                                if hum.Name ~= "Head" then
                                    if hum:IsA("Humanoid") and not v277.hum then
                                        hookHumanoid(v277, hum)
                                    end

                                    return
                                end

                                local v280 = v277
                                local head = v280.model:FindFirstChild("Head")
                                v280.head = if head and head:IsA("BasePart") then head else nil
                                paint(v280)
                            end
                        )
                    )

                    table.insert(
                        v277.conns,
                        model.ChildRemoved:Connect(
                            function(a282)
                                --[[
                                  line: 837
                                  upvalues:
                                    v277 (copy, index: 1)
                                    paint (copy, index: 2)
                                ]]
                                if a282.Name == "Head" then
                                    local v283 = v277
                                    local head = v283.model:FindFirstChild("Head")
                                    v283.head = if head and head:IsA("BasePart") then head else nil
                                    paint(v283)
                                end
                            end
                        )
                    )

                    table.insert(
                        v277.conns,
                        model.AttributeChanged:Connect(
                            function(a285)
                                --[[
                                  line: 842
                                  upvalues:
                                    v277 (copy, index: 1)
                                    roleOf (copy, index: 2)
                                    model (copy, index: 3)
                                    paint (copy, index: 4)
                                    v144 (copy, index: 5)
                                    v22 (copy, index: 6)
                                    paintOutline (copy, index: 7)
                                ]]
                                if a285 == "Team" or a285 == "MatchId" or a285 == "DisplayName" or a285 == "Level" then
                                    v277.role = roleOf(model)
                                    paint(v277)

                                    return
                                end

                                if a285 == "GunFinal" then
                                    if model:GetAttribute("GunFinal") == true then
                                        v144[model] = os.clock() + 4

                                        task.delay(
                                            4.05,
                                            function()
                                                --[[
                                                  line: 849
                                                  upvalues:
                                                    v22 (copy, index: 1)
                                                    model (copy, index: 2)
                                                    v277 (copy, index: 3)
                                                    paintOutline (copy, index: 4)
                                                ]]
                                                if v22[model] == v277 then
                                                    paintOutline(v277)
                                                end
                                            end
                                        )
                                    end

                                    paintOutline(v277)
                                end
                            end
                        )
                    )

                    table.insert(
                        v277.conns,
                        model:GetAttributeChangedSignal("Armor"):Connect(
                            function()
                                --[[
                                  line: 858
                                  upvalues:
                                    paintArmor (copy, index: 1)
                                    v277 (copy, index: 2)
                                ]]
                                paintArmor(v277)
                            end
                        )
                    )
                    table.insert(
                        v277.conns,
                        model:GetAttributeChangedSignal("MaxArmor"):Connect(
                            function()
                                --[[
                                  line: 861
                                  upvalues:
                                    paintArmor (copy, index: 1)
                                    v277 (copy, index: 2)
                                ]]
                                paintArmor(v277)
                            end
                        )
                    )

                    table.insert(
                        v277.conns,
                        model.AncestryChanged:Connect(
                            function(a286, a287)
                                --[[
                                  line: 864
                                  upvalues:
                                    detach (copy, index: 1)
                                    model (copy, index: 2)
                                ]]
                                if not a287 then
                                    detach(model)
                                end
                            end
                        )
                    )

                    local head2 = v277.model:FindFirstChild("Head")

                    if not head2 or not head2:IsA("BasePart") then
                        head = nil
                        v277.head = head
                        paint(v277)

                        return
                    end

                    head = head2
                    v277.head = head
                    paint(v277)
                end
            end
        end

        local function watchPlayer(player: Player?)
            --[[
              name: watchPlayer
              line: 873
              upvalues:
                localPlayer (copy, index: 1)
                v273 (ref,  index: 2)
                detach (copy, index: 3)
                workspace (copy, index: 4)
                attach (copy, index: 5)
                v22 (copy, index: 6)
                roleOf (copy, index: 7)
                paint (copy, index: 8)
                paintQueue (copy, index: 9)
                lobbyName (copy, index: 10)
                paintRank (copy, index: 11)
            ]]
            if player == localPlayer and not v273 then
                return
            end

            local character = nil
            local v292 = nil

            local function setChar(character2)
                --[[
                  name: setChar
                  line: 879
                  upvalues:
                    character (ref,  index: 1)
                    detach (copy, index: 2)
                    v292 (ref,  index: 3)
                    workspace (copy, index: 4)
                    attach (copy, index: 5)
                ]]
                if character ~= character2 then
                    if character then
                        detach(character)
                    end

                    if v292 then
                        v292:Disconnect()
                        v292 = nil
                    end

                    character = character2

                    if character2 then
                        v292 = character2.AncestryChanged:Connect(
                            function()
                                --[[
                                  line: 894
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
                      line: 906
                      upvalues:
                        character (ref,  index: 1)
                        detach (copy, index: 2)
                        v292 (ref,  index: 3)
                    ]]
                    if character2 ~= character then
                        detach(character2)
                    elseif character ~= nil then
                        if character then
                            detach(character)
                        end

                        if v292 then
                            v292:Disconnect()
                            v292 = nil
                        end

                        character = nil
                    end
                end
            )

            player:GetPropertyChangedSignal("Character"):Connect(
                function()
                    --[[
                      line: 913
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
                      line: 916
                      upvalues:
                        player (copy, index: 1)
                        v22 (copy, index: 2)
                        roleOf (copy, index: 3)
                        paint (copy, index: 4)
                    ]]
                    local character = player.Character

                    if const v297 = character and v22[character] then
                        v297.role = roleOf(character)
                        paint(v297)
                    end
                end
            )

            for _, attribute in {"Queued", "QueueFound"} do
                player:GetAttributeChangedSignal(attribute):Connect(
                    function()
                        --[[
                          line: 925
                          upvalues:
                            player (copy, index: 1)
                            v22 (copy, index: 2)
                            paintQueue (copy, index: 3)
                        ]]
                        local v300 = player.Character
                        v300 = v300 and v22[v300]

                        if v300 then
                            paintQueue(v300)
                        end
                    end
                )
            end

            player:GetAttributeChangedSignal("Streak"):Connect(
                function()
                    --[[
                      line: 933
                      upvalues:
                        player (copy, index: 1)
                        v22 (copy, index: 2)
                        lobbyName (copy, index: 3)
                    ]]
                    local v301 = player.Character
                    v301 = v301 and v22[v301]

                    if v301 and v301.bbName then
                        v301.bbName.Text = lobbyName(v301)
                    end
                end
            )

            player:GetAttributeChangedSignal("Trophies"):Connect(
                function()
                    --[[
                      line: 940
                      upvalues:
                        player (copy, index: 1)
                        v22 (copy, index: 2)
                        paintRank (copy, index: 3)
                    ]]
                    local v302 = player.Character
                    v302 = v302 and v22[v302]

                    if v302 then
                        paintRank(v302)
                    end
                end
            )

            player:GetAttributeChangedSignal("TribeTag"):Connect(
                function()
                    --[[
                      line: 949
                      upvalues:
                        player (copy, index: 1)
                        v22 (copy, index: 2)
                        paint (copy, index: 3)
                    ]]
                    local v303 = player.Character
                    v303 = v303 and v22[v303]

                    if v303 then
                        paint(v303)
                    end
                end
            )

            player:GetAttributeChangedSignal("Level"):Connect(
                function()
                    --[[
                      line: 956
                      upvalues:
                        player (copy, index: 1)
                        v22 (copy, index: 2)
                        paint (copy, index: 3)
                    ]]
                    local v304 = player.Character
                    v304 = v304 and v22[v304]

                    if v304 then
                        paint(v304)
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
        local v309 = nil

        local function cameraModule()
            --[[
              name: cameraModule
              line: 977
              upvalues:
                v309 (ref, index: 1)
            ]]
            if v309 == nil then
                local success, Camera = pcall(
                    function()
                        --[[
                          line: 979
                        ]]
                        return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Camera")))
                    end
                )

                if not success or type(Camera) ~= "table" then
                    v309 = false
                else
                    v309 = Camera
                end
            end

            return v309 or nil
        end

        local function drawnPart(a314)
            --[[
              name: drawnPart
              line: 986
              upvalues:
                v309 (ref, index: 1)
            ]]
            if v309 == nil then
                local success, Camera = pcall(
                    function()
                        --[[
                          line: 979
                        ]]
                        return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Camera")))
                    end
                )

                if not success or type(Camera) ~= "table" then
                    v309 = false
                else
                    v309 = Camera
                end
            end

            local v317 = v309 or nil

            if v317 and type(v317.Drawn) == "function" then
                local success, result = pcall(v317.Drawn, a314)

                if success and typeof(result) == "Instance" then
                    return result
                end
            end

            return a314
        end

        local function paintSelf()
            --[[
              name: paintSelf
              line: 996
              upvalues:
                localPlayer (copy, index: 1)
                state (copy, index: 2)
                a10 (copy, index: 3)
                v273 (ref,  index: 4)
                ui2 (ref,  index: 5)
                ui (copy, index: 6)
                parent (copy, index: 7)
                fonts (copy, index: 8)
                colors (copy, index: 9)
                ui3 (ref,  index: 10)
                v309 (ref,  index: 11)
            ]]
            local streak = localPlayer:GetAttribute("Streak")
            local character = localPlayer.Character
            local head = character and character:FindFirstChild("Head")

            if type(streak) ~= "number"
                or not (2 <= streak)
                or head == nil
                or state.SeesMatch()
                or a10.HudHidden
                or v273
            then
                if ui2 then
                    ui2.Enabled = false
                end

                return
            end

            local v324

            if not ui2 then
                local parent2 = ui.new("BillboardGui", {Name = "MyStreak", StudsOffsetWorldSpace = Vector3.new(0, 1.899999976158142, 0), LightInfluence = 0, AlwaysOnTop = false, MaxDistance = 90, ResetOnSpawn = false, Active = false, Size = UDim2.new(2.2, 40, 0.6, 12), Parent = parent})
                local parent3 = ui.new("TextLabel", {Name = "Streak", Text = "", TextScaled = true, Size = UDim2.fromScale(1, 1), FontFace = fonts.Heavy, TextColor3 = Color3.fromRGB(255, 162, 74), Parent = parent2})
                ui.new("UITextSizeConstraint", {MaxTextSize = 22, MinTextSize = 10, Parent = parent3})
                ui.TextStroke(colors.Void, 1.6, 0.15).Parent = parent3
                ui2 = parent2
                ui3 = parent3
            end

            local ui4 = ui2

            if v309 == nil then
                local success, Camera = pcall(
                    function()
                        --[[
                          line: 979
                        ]]
                        return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Camera")))
                    end
                )

                if not success or type(Camera) ~= "table" then
                    v309 = false
                else
                    v309 = Camera
                end
            end

            local v330 = v309 or nil

            if not v330 or type(v330.Drawn) ~= "function" then
                v324 = head
            else
                local success, result = pcall(v330.Drawn, head)

                if not success or typeof(result) ~= "Instance" then
                    v324 = head
                else
                    v324 = result
                end
            end

            ui4.Adornee = v324
            ui3.Text = string.format("🔥 %d", (math.floor(streak)))
            ui4.Enabled = true
        end

        localPlayer:GetAttributeChangedSignal("Streak"):Connect(paintSelf)

        task.spawn(
            function()
                --[[
                  line: 1041
                  upvalues:
                    v309 (ref,  index: 1)
                    paintSelf (copy, index: 2)
                ]]
                if v309 == nil then
                    local success, Camera = pcall(
                        function()
                            --[[
                              line: 979
                            ]]
                            return (require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Camera")))
                        end
                    )

                    if not success or type(Camera) ~= "table" then
                        v309 = false
                    else
                        v309 = Camera
                    end
                end

                local v335 = v309 or nil
                v335 = v335 and v335.DrawnChanged

                if v335 then
                    v335:Connect(
                        function()
                            --[[
                              line: 1045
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
                  line: 1050
                  upvalues:
                    paintSelf (copy, index: 1)
                ]]
                character:WaitForChild("Head", 10)
                paintSelf()
            end
        )

        state.PlayerStateChanged:Connect(paintSelf)
        a10.HudHiddenChanged:Connect(paintSelf)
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
                      line: 1059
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
                      line: 1069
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
              line: 1077
              upvalues:
                v22 (copy, index: 1)
                roleOf (copy, index: 2)
                paint (copy, index: 3)
            ]]
            for character, v346 in v22 do
                v346.role = roleOf(character)
                paint(v346)
            end
        end

        state.PlayerStateChanged:Connect(repaintAll)
        state.WatchChanged:Connect(repaintAll)

        state.AttrChanged:Connect(
            function(a347)
                --[[
                  line: 1085
                  upvalues:
                    repaintAll (copy, index: 1)
                ]]
                if a347 == "Team" or a347 == "MatchId" then
                    repaintAll()
                end
            end
        )

        state.MatchChanged:Connect(
            function()
                --[[
                  line: 1090
                  upvalues:
                    v22 (copy, index: 1)
                    roleOf (copy, index: 2)
                    paint (copy, index: 3)
                ]]
                for character, v349 in v22 do
                    local role = roleOf(character)

                    if role ~= v349.role then
                        v349.role = role
                        paint(v349)
                    end
                end
            end
        )

        a10.HudHiddenChanged:Connect(
            function()
                --[[
                  line: 1099
                  upvalues:
                    v22 (copy, index: 1)
                    a10 (copy, index: 2)
                    paintQueue (copy, index: 3)
                ]]
                for _, v352 in v22 do
                    if v352.flat and a10.HudHidden then
                        v352.flat.frame.Visible = false
                    end

                    if v352.bb then
                        v352.bb.Enabled = v352.role == "lobby" and v352.head ~= nil and not a10.HudHidden
                    end

                    paintQueue(v352)
                end
            end
        )

        local filterDescendantsInstances = {}
        local v354 = 0

        ui.Every(
            parent,
            0.2,
            function()
                --[[
                  line: 1114
                  upvalues:
                    v354 (ref,  index: 1)
                    players (copy, index: 2)
                    localPlayer (copy, index: 3)
                    v273 (ref,  index: 4)
                    v22 (copy, index: 5)
                    workspace (copy, index: 6)
                    attach (copy, index: 7)
                    state (copy, index: 8)
                    filterDescendantsInstances (copy, index: 9)
                    raycastParams (copy, index: 10)
                    Combat (copy, index: 11)
                    setFaded (copy, index: 12)
                    v164 (copy, index: 13)
                    refreshActive (copy, index: 14)
                    alive (copy, index: 15)
                ]]
                local timestamp = os.clock()

                if v354 <= timestamp then
                    v354 = timestamp + 1

                    for _, player in players:GetPlayers() do
                        if const character = player.Character then
                            if player == localPlayer and not v273 then
                                continue
                            end

                            if not v22[character] and character:IsDescendantOf(workspace) then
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
                local v362 = if head and head:IsA("BasePart") and not state.Watching() then head.Position else nil
                local v363 = false

                for v364, v365 in v22 do
                    if v365.role == "enemy" or v365.role == "ally" then
                        local v366
                        local visibleLos = false
                        local smoked = false
                        local head2 = v365.head
                        local v370 = v365.role ~= "enemy" and 450 or 200

                        if head2 and alive(v365) then
                            local direction = head2.Position - position

                            if direction.Magnitude <= v370 then
                                table.clear(filterDescendantsInstances)
                                table.insert(filterDescendantsInstances, v364)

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

                            if v365.role == "enemy" then
                                smoked = Combat.SmokeBlocks(position, head2.Position)
                                    or v362 ~= nil and Combat.SmokeBlocks(v362, head2.Position)
                                visibleLos = visibleLos and not smoked
                            end
                        end

                        if smoked ~= v365.smoked then
                            v365.smoked = smoked
                            v363 = true
                        end

                        if v365.role == "ally" and v365.flat then
                            setFaded(v365.flat, not visibleLos)
                            v366 = v363
                        else
                            v366 = visibleLos ~= v365.visibleLOS or v363
                        end

                        v365.visibleLOS = visibleLos
                        v363 = v366
                    end

                    local v374 = v365.head ~= nil
                        and alive(v365)
                        and (v365.role == "ally" or v365.role == "enemy" and v365.visibleLOS)

                    if v374 == v365.listed or v374 and not (#v164 < 12) then
                        local v375 = v365.outline ~= nil
                        local v376 = false

                        if v365.role == "enemy" then
                            local v377 = alive(v365)
                            v376 = v377 and v365.head ~= nil and not v365.smoked
                        end

                        if v375 ~= v376 then
                            v363 = true
                        end
                    else
                        v363 = true
                    end
                end

                if v363 then
                    refreshActive()
                end
            end
        )

        a10.Debug.plateSelf = function(a378)
            --[[
              line: 1193
              upvalues:
                v273 (ref,  index: 1)
                localPlayer (copy, index: 2)
                watchPlayer (copy, index: 3)
                v22 (copy, index: 4)
                detach (copy, index: 5)
                paintSelf (copy, index: 6)
            ]]
            v273 = a378 == true
            local character = localPlayer.Character

            if v273 then
                watchPlayer(localPlayer)
            elseif character and v22[character] then
                detach(character)
            end

            paintSelf()

            return true
        end

        a10.Debug.plates = function()
            --[[
              line: 1205
              upvalues:
                v164 (copy, index: 1)
                v22 (copy, index: 2)
                players (copy, index: 3)
                renderSteppedConnection (ref,  index: 4)
                a10 (copy, index: 5)
                alive (copy, index: 6)
            ]]
            local v380 = {}

            for _, v382 in v164 do
                v380[v382] = true
            end

            local plates = {}

            for character, v385 in v22 do
                local v386 = {}
                local v387 = character:GetAttribute("DisplayName")

                if type(v387) ~= "string" or v387 == "" then
                    v387 = if const player = players:GetPlayerFromCharacter(character) then player.DisplayName else character.Name
                end

                v386.name = v387
                v386.role = v385.role
                v386.head = v385.head ~= nil
                local alive2 = alive(v385)
                v386.alive = alive2
                v386.hp = not v385.hum and -1 or math.floor(v385.hum.Health)
                v386.los = v385.visibleLOS
                v386.smoked = v385.smoked
                v386.active = v380[v385] == true
                v386.visible = v385.flat ~= nil and v385.flat.frame.Visible
                v386.onScreen = v385.onScreen
                v386.parent = not character.Parent and "nil" or character.Parent.Name
                table.insert(plates, v386)
            end

            local v390 = {plates = plates}
            local render = renderSteppedConnection ~= nil
            v390.render = render
            v390.hudHidden = a10.HudHidden == true

            return v390
        end
    end)
}