local guiService = game:GetService("GuiService")
local textService = game:GetService("TextService")
local workspace = game:GetService("Workspace")
local LetterLayout = require(script.Parent.Parent:WaitForChild("LetterLayout"))
local v5 = {}
local color3 = Color3.fromRGB(226, 236, 244)
local color32 = Color3.fromRGB(8, 14, 36)
local v8 = nil
local parent = nil
local v10 = {}
v5.KICK_Y = 0.13
v5.LINE_Y = 0.84
v5.KICK = 60
v5.LINE = 72

local function cap(a12)
    --[[
      name: cap
      line: 39
    ]]
    return Color3.new(math.min(a12.R, 0.93), math.min(a12.G, 0.93), (math.min(a12.B, 0.93)))
end

function v5.Open(a13)
    --[[
      name: Open
      line: 43
      upvalues:
        v5 (copy, index: 1)
        v8 (ref,  index: 2)
        parent (ref,  index: 3)
    ]]
    v5.Close()
    v8 = a13
    local trailerTitles = Instance.new("Frame")
    trailerTitles.Name = "TrailerTitles"
    trailerTitles.BackgroundTransparency = 1
    trailerTitles.Size = UDim2.fromScale(1, 1)
    trailerTitles.ZIndex = 12
    trailerTitles.Parent = a13.canvas
    parent = trailerTitles
end

function v5.Close()
    --[[
      name: Close
      line: 55
      upvalues:
        v10 (copy, index: 1)
        parent (ref,  index: 2)
        v8 (ref,  index: 3)
    ]]
    for _, v16 in v10 do
        pcall(
            function()
                --[[
                  line: 57
                  upvalues:
                    v16 (copy, index: 1)
                ]]
                v16.frame:Destroy()
            end
        )
    end

    table.clear(v10)

    if parent then
        parent:Destroy()
        parent = nil
    end

    v8 = nil
end

local function label(parent: Frame, text, textSize, fontFace, textColor3: Color3, zIndex)
    --[[
      name: label
      line: 69
      upvalues:
        color32 (copy, index: 1)
    ]]
    local parent2 = Instance.new("TextLabel")
    parent2.BackgroundTransparency = 1
    parent2.AutoLocalize = false
    parent2.AnchorPoint = Vector2.new(0.5, 0.5)
    parent2.Position = UDim2.fromScale(0.5, 0.5)
    parent2.Size = UDim2.new(0, math.ceil(textSize * 0.9) + 8, 1, 0)
    parent2.Text = text
    parent2.FontFace = fontFace
    parent2.TextSize = textSize
    parent2.TextColor3 = textColor3
    parent2.TextTransparency = 1
    parent2.ZIndex = zIndex

    if textColor3 ~= color32 then
        local uiStroke = Instance.new("UIStroke")
        uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        uiStroke.Color = color32
        uiStroke.Thickness = math.max(1.5, textSize * 0.03)
        uiStroke.Transparency = 1
        uiStroke.LineJoinMode = Enum.LineJoinMode.Round
        uiStroke.Parent = parent2
    end

    parent2.Parent = parent

    return parent2
end

local function splittable(a27)
    --[[
      name: splittable
      line: 97
    ]]
    for _, v29 in utf8.codes(a27) do
        if 768 <= v29 and v29 < 880 then
            return false
        end

        if 1279 < v29 then
            return false
        end
    end

    return true
end

function v5.word(key, a31, options)
    --[[
      name: word
      line: 106
      upvalues:
        v10 (copy, index: 1)
        v8 (ref,  index: 2)
        color3 (copy, index: 3)
        parent (ref,  index: 4)
        color32 (copy, index: 5)
        label (copy, index: 6)
        LetterLayout (copy, index: 7)
        textService (copy, index: 8)
    ]]
    local backing
    local wholeS
    local v35 = options or {}

    if const v36 = v10[key] then
        pcall(
            function()
                --[[
                  line: 110
                  upvalues:
                    v36 (copy, index: 1)
                ]]
                v36.frame:Destroy()
            end
        )
    end

    local ctx = v8 and v8.ctx
    local v38 = a31

    if not v35.raw and ctx and ctx.Loc and type(ctx.Loc.T) == "function" then
        local success, result = pcall(ctx.Loc.T, a31)

        if success and type(result) == "string" then
            v38 = result
        end
    end

    local size = v35.size or 64
    local v42 = math.max(3, (math.floor((size * 0.06) + 0.5)))
    local fonts = ctx and ctx.Theme and ctx.Theme.Fonts
    local font = fonts and fonts[v35.font or "Display"] or Font.fromEnum(Enum.Font.GothamBlack)
    local v45 = v35.color or color3
    local color33 = Color3.new(math.min(v45.R, 0.93), math.min(v45.G, 0.93), (math.min(v45.B, 0.93)))
    local z = v35.z or 13
    local extra = (v35.tracking or 0) * size
    local v49 = utf8.len(v38) or #v38
    local flooredValue = math.floor(size * 1.3)
    local v51 = math.floor(((v49 * size) * 0.72) + (v49 * extra)) + 60
    local frame = Instance.new("Frame")
    frame.Name = "Word_" .. key
    frame.BackgroundTransparency = 1
    local v53 = v35.anchor or Vector2.new(0.5, 0.5)
    frame.AnchorPoint = v53
    frame.Size = UDim2.fromOffset(v51, flooredValue)
    frame.Visible = false
    frame.ZIndex = z
    frame.Parent = parent
    local scale = Instance.new("UIScale")
    scale.Parent = frame
    local shadow = v35.shadow == true
    local whole = Instance.new("Frame")
    whole.Name = "Whole"
    whole.BackgroundTransparency = 1
    whole.Size = UDim2.fromScale(1, 1)
    whole.Parent = frame
    local v57 = nil

    if v35.backing == false then
        backing = v57
    elseif not (size <= 120) then
        backing = v57
    else
        backing = Instance.new("ImageLabel")
        backing.Name = "Backing"
        backing.BackgroundTransparency = 1
        backing.Image = "rbxassetid://97800992243662"
        backing.ImageColor3 = color32
        backing.ImageTransparency = 1
        backing.AnchorPoint = Vector2.new(0.5, 0.5)
        backing.Position = UDim2.fromScale(0.5, 0.5)
        backing.Size = UDim2.new(1, math.floor(size * 1.2), 2.1, 0)
        backing.ZIndex = 0
        backing.Parent = frame
    end

    local wholeL = label(whole, v38, size, font, color33, z + 1)
    wholeL.Size = UDim2.fromScale(1, 1)

    if shadow then
        wholeS = label(whole, v38, size, font, color32, z)
        wholeS.Size = UDim2.fromScale(1, 1)
        wholeS.Position = UDim2.new(0.5, v42, 0.5, v42)
    else
        wholeS = nil
    end

    local v59 = {ready = false, touched = false, frame = frame, scale = scale, whole = whole, wholeL = wholeL, wholeS = wholeS, letters = {}, extra = extra, last = {}}
    local v60 = v38
    local v61 = true

    for _, v63 in utf8.codes(v60) do
        if 768 <= v63 and v63 < 880 or 1279 < v63 then
            v61 = false
            break
        end
    end

    if v61 then
        local letters = {}

        for _, v66 in utf8.codes(v38) do
            local text = utf8.char(v66)

            if text ~= " " then
                local holder = Instance.new("Frame")
                holder.BackgroundTransparency = 1
                holder.AnchorPoint = Vector2.new(0.5, 0.5)
                holder.Size = UDim2.new(0, math.ceil(size * 0.9) + 8, 1, 0)
                holder.Visible = false
                holder.Parent = frame

                local label2 = label(holder, text, size, font, color33, z + 1)
                label2.Size = UDim2.fromScale(1, 1)
                local shadow2 = nil

                if shadow then
                    shadow2 = label(holder, text, size, font, color32, z)
                    shadow2.Size = UDim2.fromScale(1, 1)
                    shadow2.Position = UDim2.new(0.5, v42, 0.5, v42)
                end

                table.insert(letters, {x = 0, holder = holder, label = label2, shadow = shadow2})
            end
        end

        v59.letters = letters

        task.spawn(
            function()
                --[[
                  line: 213
                  upvalues:
                    LetterLayout (copy, index: 1)
                    v38 (ref,  index: 2)
                    font (copy, index: 3)
                    size (copy, index: 4)
                    textService (copy, index: 5)
                    letters (copy, index: 6)
                    frame (copy, index: 7)
                    v59 (copy, index: 8)
                ]]
                local v71 = {}
                local success, result = pcall(
                    function()
                        --[[
                          line: 215
                          upvalues:
                            LetterLayout (copy, index: 1)
                            v38 (ref,  index: 2)
                            v71 (copy, index: 3)
                            font (copy, index: 4)
                            size (copy, index: 5)
                            textService (copy, index: 6)
                        ]]
                        return (LetterLayout.Place(
                            v38,
                            function(text)
                                --[[
                                  line: 216
                                  upvalues:
                                    v71 (copy, index: 1)
                                    font (copy, index: 2)
                                    size (copy, index: 3)
                                    textService (copy, index: 4)
                                ]]
                                if const v75 = v71[text] then
                                    return v75
                                end

                                local params = Instance.new("GetTextBoundsParams")
                                params.Text = text
                                params.Font = font
                                params.Size = size
                                params.Width = 1e+05
                                local x = textService:GetTextBoundsAsync(params).X
                                v71[text] = x

                                return x
                            end
                        ))
                    end
                )

                if success and type(result) == "table" and #result == #letters and frame.Parent then
                    for v78, v79 in result do
                        letters[v78].x = v79.x
                        letters[v78].holder.Size = UDim2.new(0, math.ceil(v79.w) + 24, 1, 0)
                    end

                    v59.ready = true
                    v59.last = {}
                end
            end
        )
    end

    local function setT(t, a82)
        --[[
          name: setT
          line: 241
        ]]
        if t and t.TextTransparency ~= a82 then
            t.TextTransparency = a82

            if const uiStroke = t:FindFirstChildOfClass("UIStroke") then
                uiStroke.Transparency = a82
            end
        end
    end

    function v59.hide()
        --[[
          name: hide
          line: 250
          upvalues:
            frame (copy, index: 1)
        ]]
        if frame.Visible then
            frame.Visible = false
        end
    end

    function v59.set(a84, position: UDim2, a86, a87)
        --[[
          name: set
          line: 255
          upvalues:
            v59 (copy, index: 1)
            frame (copy, index: 2)
            scale (copy, index: 3)
            backing (ref,  index: 4)
            whole (copy, index: 5)
            extra (copy, index: 6)
            wholeL (copy, index: 7)
            wholeS (ref,  index: 8)
        ]]
        v59.touched = true
        local visible = 0.001 < a84

        if frame.Visible ~= visible then
            frame.Visible = visible
        end

        if not visible then
            return
        end

        if frame.Position ~= position then
            frame.Position = position
        end

        local scale2 = a86 or 1

        if scale.Scale ~= scale2 then
            scale.Scale = scale2
        end

        local v90 = 1 - a84
        local v91 = 1 - a84 * 0.8

        if backing then
            local imageTransparency = 1 - a84 * 0.55

            if backing.ImageTransparency ~= imageTransparency then
                backing.ImageTransparency = imageTransparency
            end
        end

        if not v59.ready then
            if not whole.Visible then
                whole.Visible = true
            end

            if wholeL and wholeL.TextTransparency ~= v90 then
                wholeL.TextTransparency = v90

                if const uiStroke = wholeL:FindFirstChildOfClass("UIStroke") then
                    uiStroke.Transparency = v90
                end
            end

            local textLabel = wholeS

            if textLabel and textLabel.TextTransparency ~= v91 then
                textLabel.TextTransparency = v91

                if const uiStroke = textLabel:FindFirstChildOfClass("UIStroke") then
                    uiStroke.Transparency = v91
                end
            end

            return
        end

        if whole.Visible then
            whole.Visible = false
        end

        local letterCount = #v59.letters

        for v97, letter in v59.letters do
            if not letter.holder.Visible then
                letter.holder.Visible = true
            end

            local px = math.floor(((letter.x + ((v97 - 1 - ((letterCount - 1) / 2)) * extra)) * (a87 or 1)) + 0.5)

            if letter.px ~= px then
                letter.px = px
                letter.holder.Position = UDim2.new(0.5, px, 0.5, 0)
            end

            local label = letter.label

            if label and label.TextTransparency ~= v90 then
                label.TextTransparency = v90

                if const uiStroke = label:FindFirstChildOfClass("UIStroke") then
                    uiStroke.Transparency = v90
                end
            end

            if const shadow = letter.shadow then
                if shadow.TextTransparency == v91 then
                    continue
                end

                shadow.TextTransparency = v91
                local uiStroke = shadow:FindFirstChildOfClass("UIStroke")
                if not uiStroke then
                    continue
                end

                uiStroke.Transparency = v91
            end
        end
    end

    v10[key] = v59

    return v59
end

function v5.project(worldPoint: Vector3)
    --[[
      name: project
      line: 310
      upvalues:
        workspace (copy, index: 1)
        parent (ref,  index: 2)
        guiService (copy, index: 3)
    ]]
    local camera = workspace.CurrentCamera
    local frame = parent

    if not camera or not frame then
        return UDim2.fromScale(0.5, 0.5), false
    end

    local v107, v108 = camera:WorldToViewportPoint(worldPoint)
    local firstAncestorWhichIsA = frame:FindFirstAncestorWhichIsA("ScreenGui")
    local v110 = if firstAncestorWhichIsA and not firstAncestorWhichIsA.IgnoreGuiInset then guiService:GetGuiInset() else Vector2.zero
    local absolutePosition = frame.AbsolutePosition
    local absoluteSize = frame.AbsoluteSize

    if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
        return UDim2.fromScale(0.5, 0.5), false
    end

    local v113 = ((v107.X - v110.X) - absolutePosition.X) / absoluteSize.X
    local v114 = ((v107.Y - v110.Y) - absolutePosition.Y) / absoluteSize.Y
    local udim2 = UDim2.fromScale(v113, v114)
    local v116 = v108 and 0 < v107.Z
    return udim2, v116
end

function v5.begin()
    --[[
      name: begin
      line: 328
      upvalues:
        v10 (copy, index: 1)
    ]]
    for _, v118 in v10 do
        v118.touched = false
    end
end

function v5.render(a119)
    --[[
      name: render
      line: 334
      upvalues:
        v10 (copy, index: 1)
    ]]
    for _, v121 in v10 do
        if not v121.touched then
            v121.hide()
        end
    end
end

function v5.hideAll()
    --[[
      name: hideAll
      line: 343
      upvalues:
        v10 (copy, index: 1)
    ]]
    for _, v123 in v10 do
        v123.hide()
    end
end

return v5