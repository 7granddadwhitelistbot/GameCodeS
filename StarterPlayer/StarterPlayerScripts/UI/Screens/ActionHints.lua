local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local v3 = {}

local function M1(label)
    --[[
      name: M1
      line: 43
    ]]
    return {key = "M1", action = "Attack", pad = Enum.KeyCode.ButtonR2, label = label}
end

local function M2(label)
    --[[
      name: M2
      line: 46
    ]]
    return {key = "M2", action = "Aim", pad = Enum.KeyCode.ButtonL2, label = label}
end

;({key = "R", action = "Reload", label = "reload", reload = true}).pad = Enum.KeyCode.ButtonX
local v8 = {key = "M2", action = "Aim", label = "throw", pad = Enum.KeyCode.ButtonL2, hatchet = true}
local v9 = {
    Bow = {bit = 0, acts = {{key = "M1", action = "Attack", label = "draw", pad = Enum.KeyCode.ButtonR2}, {key = "M2", action = "Aim", label = "zoom", pad = Enum.KeyCode.ButtonL2}}},
    Crossbow = {bit = 1, acts = {{key = "M1", action = "Attack", label = "fire", pad = Enum.KeyCode.ButtonR2}, {key = "M2", action = "Aim", label = "aim", pad = Enum.KeyCode.ButtonL2}}},
    Musket = {bit = 2, acts = {{key = "M1", action = "Attack", label = "fire", pad = Enum.KeyCode.ButtonR2}, {key = "M2", action = "Aim", label = "aim", pad = Enum.KeyCode.ButtonL2}}},
    Pistol = {bit = 3, acts = {{key = "M1", action = "Attack", label = "fire", pad = Enum.KeyCode.ButtonR2}, {key = "M2", action = "Aim", label = "aim", pad = Enum.KeyCode.ButtonL2}}},
    Blunderbuss = {bit = 4, acts = {{key = "M1", action = "Attack", label = "fire", pad = Enum.KeyCode.ButtonR2}}},
    Knives = {bit = 5, acts = {{key = "M1", action = "Attack", label = "throw", pad = Enum.KeyCode.ButtonR2}}},
    Javelin = {bit = 6, acts = {{key = "M1", action = "Attack", label = "throw", pad = Enum.KeyCode.ButtonR2}, {key = "M2", action = "Aim", label = "cancel", pad = Enum.KeyCode.ButtonL2}}},
    Sling = {bit = 7, acts = {{key = "M1", action = "Attack", label = "sling", pad = Enum.KeyCode.ButtonR2}}},
    Sword = {bit = 8, acts = {{key = "M1", action = "Attack", label = "attack", pad = Enum.KeyCode.ButtonR2}, {key = "M2", action = "Aim", label = "block", pad = Enum.KeyCode.ButtonL2}}},
    Axe = {bit = 9, acts = {{key = "M1", action = "Attack", label = "chop", pad = Enum.KeyCode.ButtonR2}, {key = "M2", action = "Aim", label = "heavy", pad = Enum.KeyCode.ButtonL2}}},
    Spear = {bit = 10, acts = {{key = "M1", action = "Attack", label = "thrust", pad = Enum.KeyCode.ButtonR2}, {key = "M2", action = "Aim", label = "lunge", pad = Enum.KeyCode.ButtonL2}}},
    Dagger = {bit = 11, acts = {{key = "M1", action = "Attack", label = "stab", pad = Enum.KeyCode.ButtonR2}}},
    Club = {bit = 12, acts = {{key = "M1", action = "Attack", label = "smash", pad = Enum.KeyCode.ButtonR2}}},
    Bomb = {bit = 13, acts = {{key = "M1", action = "Attack", label = "throw", pad = Enum.KeyCode.ButtonR2}, {key = "M2", action = "Aim", label = "cancel", pad = Enum.KeyCode.ButtonL2}}},
    Herbs = {bit = 14, acts = {{key = "M1", action = "Attack", label = "eat", pad = Enum.KeyCode.ButtonR2}}},
    Trap = {bit = 15, acts = {{key = "M1", action = "Attack", label = "set", pad = Enum.KeyCode.ButtonR2}}},
    Bandage = {bit = 16, acts = {{key = "M1", action = "Attack", label = "use", pad = Enum.KeyCode.ButtonR2}}},
    Tonic = {bit = 17, acts = {{key = "M1", action = "Attack", label = "eat", pad = Enum.KeyCode.ButtonR2}}},
    Horn = {bit = 18, acts = {{key = "M1", action = "Attack", label = "blow", pad = Enum.KeyCode.ButtonR2}}},
    Shield = {bit = 19, acts = {{key = "M1", action = "Attack", label = "bash", pad = Enum.KeyCode.ButtonR2}, {key = "M2", action = "Aim", label = "block", pad = Enum.KeyCode.ButtonL2}}},
    Wall = {bit = 20, acts = {{key = "M1", action = "Attack", label = "build", pad = Enum.KeyCode.ButtonR2}}},
    Gauntlets = {bit = 21, acts = {{key = "M1", action = "Attack", label = "punch", pad = Enum.KeyCode.ButtonR2}, {key = "M2", action = "Aim", label = "dash", pad = Enum.KeyCode.ButtonL2}}},
    Scythe = {bit = 22, acts = {{key = "M1", action = "Attack", label = "sweep", pad = Enum.KeyCode.ButtonR2}, {key = "M2", action = "Aim", label = "dash", pad = Enum.KeyCode.ButtonL2}}},
    Katana = {bit = 23, acts = {{key = "M1", action = "Attack", label = "cut", pad = Enum.KeyCode.ButtonR2}, {key = "M2", action = "Aim", label = "parry", pad = Enum.KeyCode.ButtonL2}}},
    Hatchets = {bit = 24, acts = {{key = "M1", action = "Attack", label = "chop", pad = Enum.KeyCode.ButtonR2}, v8}}
}

function v3.Init(a10)
    --[[
      name: Init
      line: 86
      upvalues:
        players (copy, index: 1)
        replicatedStorage (copy, index: 2)
        v9 (copy, index: 3)
    ]]
    local result
    local text
    local ui = a10.UI
    local theme = a10.Theme
    local state = a10.State
    local weaponInfo = a10.WeaponInfo
    local colors = theme.Colors
    local fonts = theme.Fonts
    local localPlayer = players.LocalPlayer
    local kindsMask = 0
    local matchesSeen = 0
    local loaded = false

    local function loadFromProfile()
        --[[
          name: loadFromProfile
          line: 95
          upvalues:
            state (copy, index: 1)
            loaded (ref,  index: 2)
            kindsMask (ref,  index: 3)
            matchesSeen (ref,  index: 4)
        ]]
        local settings = state.Profile and state.Profile.settings

        if state.HasProfile and type(settings) == "table" then
            loaded = true

            if type(settings.tutKinds) == "number" then
                kindsMask = bit32.bor(kindsMask, settings.tutKinds)
            end

            if type(settings.tutMatches) == "number" then
                matchesSeen = math.max(matchesSeen, settings.tutMatches)
            end
        end
    end

    local settings = state.Profile and state.Profile.settings

    if state.HasProfile and type(settings) == "table" then
        loaded = true

        if type(settings.tutKinds) == "number" then
            local tutKinds = settings.tutKinds
            kindsMask = bit32.bor(kindsMask, tutKinds)
        end

        if type(settings.tutMatches) == "number" then
            local tutMatches = settings.tutMatches
            matchesSeen = math.max(matchesSeen, tutMatches)
        end
    end

    state.ProfileChanged:Connect(loadFromProfile)

    local function save(a29, a30)
        --[[
          name: save
          line: 109
          upvalues:
            state (copy, index: 1)
            a10 (copy, index: 2)
        ]]
        if state.Mock then
            return
        end

        task.spawn(
            function()
                --[[
                  line: 113
                  upvalues:
                    a10 (copy, index: 1)
                    a29 (copy, index: 2)
                    a30 (copy, index: 3)
                ]]
                a10.Remotes.Invoke("ProfileAction", "SetSetting", a29, a30)
            end
        )
    end

    local v31 = false

    state.MatchEvent:Connect(
        function(a32)
            --[[
              line: 118
              upvalues:
                loaded (ref,  index: 1)
                v31 (ref,  index: 2)
                matchesSeen (ref,  index: 3)
                state (copy, index: 4)
                a10 (copy, index: 5)
            ]]
            if a32 == "MatchStart" and loaded then
                v31 = matchesSeen < 3

                if v31 then
                    matchesSeen += 1
                    local v33 = matchesSeen

                    if not state.Mock then
                        local v34 = "tutMatches"
                        task.spawn(
                            function()
                                --[[
                                  line: 113
                                  upvalues:
                                    a10 (copy, index: 1)
                                    v34 (copy, index: 2)
                                    v33 (copy, index: 3)
                                ]]
                                a10.Remotes.Invoke("ProfileAction", "SetSetting", v34, v33)
                            end
                        )
                    end
                end
            end
        end
    )

    local function newRow(parent, act, layoutOrder, a39: boolean)
        --[[
          name: newRow
          line: 131
          upvalues:
            ui (copy, index: 1)
            fonts (copy, index: 2)
            colors (copy, index: 3)
        ]]
        local layoutOrder2
        local layoutOrder3
        local ui2 = ui.new("CanvasGroup", {GroupTransparency = 0.45, Name = "Hint_" .. act.key, Size = UDim2.fromOffset(0, 32), AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = layoutOrder, Parent = parent})
        local newUi = ui.new
        local v44 = {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = if a39 then Enum.HorizontalAlignment.Right else Enum.HorizontalAlignment.Left}
        v44.VerticalAlignment = Enum.VerticalAlignment.Center
        v44.Padding = UDim.new(0, 8)
        v44.SortOrder = Enum.SortOrder.LayoutOrder
        v44.Parent = ui2
        newUi("UIListLayout", v44)
        local actionCap = ui.ActionCap
        local action = act.action
        local v47 = {Height = 26, TextSize = 15, Gamepad = act.pad}

        if a39 then
            layoutOrder2 = 2
        else
            layoutOrder2 = 1
        end

        v47.LayoutOrder = layoutOrder2
        v47.Parent = ui2
        local cap = actionCap(action, v47)
        local newUi2 = ui.new
        local v50 = {Name = "Label", TextSize = 18, Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, Text = act.label, FontFace = fonts.Bold, TextColor3 = colors.Text}

        if a39 then
            layoutOrder3 = 1
        else
            layoutOrder3 = 2
        end

        v50.LayoutOrder = layoutOrder3
        v50.Parent = ui2
        local ui3 = newUi2("TextLabel", v50)
        ui.TextStroke(colors.Void, 1, 0.55).Parent = ui3

        return {capFade = 0, group = ui2, label = ui3, cap = cap, act = act}
    end

    local parent = ui.new("Frame", {Name = "ActionStrip", Visible = false, AnchorPoint = Vector2.new(0, 1), Size = UDim2.fromOffset(200, 110), Parent = a10.Canvas.HUD})
    ui.new("UIListLayout", {FillDirection = Enum.FillDirection.Vertical, HorizontalAlignment = Enum.HorizontalAlignment.Left, VerticalAlignment = Enum.VerticalAlignment.Bottom, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = parent})
    local ui2 = ui.new("Frame", {Name = "LeftHints", AnchorPoint = Vector2.new(1, 1), Size = UDim2.fromOffset(220, 68), Visible = false, (ui.List(Enum.FillDirection.Vertical, 4, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Bottom)), Parent = a10.Canvas.HUD})
    local v54 = newRow(ui2, {key = "C", action = "Slide", label = "slide", pad = Enum.KeyCode.ButtonB}, 1, true)
    v54.group.GroupTransparency = 1
    local v55 = newRow(ui2, {key = "V", action = "View", label = "first person", pad = Enum.KeyCode.DPadUp}, 2, true)
    local camera = replicatedStorage:WaitForChild("Shared"):FindFirstChild("Camera")

    local success, result2 = pcall(
        function()
            --[[
              line: 198
              upvalues:
                camera (copy, index: 1)
            ]]
            if camera then
                return (require(camera))
            end

            return nil
        end
    )

    if not success or type(result2) ~= "table" then
        result = nil
    else
        result = result2
    end

    local function paintView()
        --[[
          name: paintView
          line: 203
          upvalues:
            result (ref,  index: 1)
            v55 (copy, index: 2)
        ]]
        local isFirstPerson = result ~= nil and result.IsFirstPerson ~= nil and result.IsFirstPerson() == true
        v55.label.Text = isFirstPerson and "third person" or "first person"
    end

    local isFirstPerson = result ~= nil and result.IsFirstPerson ~= nil and result.IsFirstPerson() == true
    local label = v55.label

    if isFirstPerson then
        text = "third person"
    else
        text = "first person"
    end

    label.Text = text

    if result and typeof(result.FirstPersonChanged) == "RBXScriptSignal" then
        result.FirstPersonChanged:Connect(paintView)
    end

    local function layout()
        --[[
          name: layout
          line: 212
          upvalues:
            a10 (copy, index: 1)
            ui (copy, index: 2)
            parent (copy, index: 3)
            ui2 (copy, index: 4)
        ]]
        local v64 = not a10.HotbarWidth and 372 or a10.HotbarWidth()
        local v65 = ui.Compact and -8 or -18
        parent.Position = UDim2.new(0.5, math.floor(v64 / 2) + 22, 1, v65)
        ui2.Position = UDim2.new(0.5, -(math.floor(v64 / 2) + 22), 1, v65)
    end

    layout()
    ui.LayoutChanged:Connect(layout)

    local function kindOf(a67)
        --[[
          name: kindOf
          line: 222
          upvalues:
            weaponInfo (copy, index: 1)
            v9 (copy, index: 2)
        ]]
        if a67 == "bandage" then
            return "Bandage"
        end

        if a67 == "healing_tonic" then
            return "Tonic"
        end

        if a67 == "palisade" then
            return "Wall"
        end

        local v68 = weaponInfo.Get(a67)
        local kind = v68 and v68.kind

        if type(kind) == "string" and v9[kind] then
            return kind
        end

        return nil
    end

    local function heldTool()
        --[[
          name: heldTool
          line: 238
          upvalues:
            localPlayer (copy, index: 1)
        ]]
        local model = localPlayer.Character
        model = model and model:FindFirstChildOfClass("Tool")

        if model and model:IsA("Tool") then
            return model
        end

        return nil
    end

    local v72 = {}
    local v73 = nil
    local v74 = 0
    local kind = nil

    local function rebuild(a77)
        --[[
          name: rebuild
          line: 249
          upvalues:
            v72 (copy, index: 1)
            v73 (ref,  index: 2)
            v9 (copy, index: 3)
            newRow (copy, index: 4)
            parent (copy, index: 5)
        ]]
        local v78

        for _, v80 in v72 do
            v80.group:Destroy()
        end

        table.clear(v72)
        v73 = a77

        if a77 then
            v78 = v9[a77]
        else
            v78 = a77
        end

        if not v78 then
            return
        end

        local actCount = #v78.acts

        for v82, act in v78.acts do
            v72[v82] = newRow(parent, act, actCount - v82, false)
        end
    end

    local function emphasize(key)
        --[[
          name: emphasize
          line: 266
          upvalues:
            v74 (ref,  index: 1)
            v72 (copy, index: 2)
            kindsMask (ref,  index: 3)
            v9 (copy, index: 4)
            state (copy, index: 5)
            a10 (copy, index: 6)
        ]]
        v74 = os.clock() + 6

        for _, v87 in v72 do
            v87.group.GroupTransparency = 1
        end

        if not bit32.btest(kindsMask, (bit32.lshift(1, v9[key].bit))) then
            kindsMask = bit32.bor(kindsMask, (bit32.lshift(1, v9[key].bit)))
            local v88 = kindsMask

            if state.Mock then
                return
            end

            local v89 = "tutKinds"
            task.spawn(
                function()
                    --[[
                      line: 113
                      upvalues:
                        a10 (copy, index: 1)
                        v89 (copy, index: 2)
                        v88 (copy, index: 3)
                    ]]
                    a10.Remotes.Invoke("ProfileAction", "SetSetting", v89, v88)
                end
            )
        end
    end

    a10.HeldWeaponChanged:Connect(
        function(a90)
            --[[
              line: 277
              upvalues:
                weaponInfo (copy, index: 1)
                v9 (copy, index: 2)
                v73 (ref,  index: 3)
                rebuild (copy, index: 4)
                loaded (ref,  index: 5)
                kindsMask (ref,  index: 6)
                a10 (copy, index: 7)
                kind (ref,  index: 8)
                emphasize (copy, index: 9)
            ]]
            local kind2

            if a90 == "bandage" then
                kind2 = "Bandage"
            elseif a90 == "healing_tonic" then
                kind2 = "Tonic"
            elseif a90 == "palisade" then
                kind2 = "Wall"
            else
                local v92 = weaponInfo.Get(a90)
                local kind3 = v92 and v92.kind

                if type(kind3) ~= "string" or not v9[kind3] then
                    kind2 = nil
                else
                    kind2 = kind3
                end
            end

            if kind2 ~= v73 then
                rebuild(kind2)
            end

            if kind2 and loaded and not bit32.btest(kindsMask, (bit32.lshift(1, v9[kind2].bit))) then
                if a10.HudHidden then
                    kind = kind2
                else
                    emphasize(kind2)
                end
            end
        end
    )

    a10.HudHiddenChanged:Connect(
        function(a94)
            --[[
              line: 291
              upvalues:
                kind (ref,  index: 1)
                v73 (ref,  index: 2)
                emphasize (copy, index: 3)
            ]]
            if not a94 and kind and kind == v73 then
                local kind2 = kind
                kind = nil
                task.defer(emphasize, kind2)
            end
        end
    )

    local function inCombat()
        --[[
          name: inCombat
          line: 299
          upvalues:
            state (copy, index: 1)
            a10 (copy, index: 2)
        ]]
        return state.Get("CombatMode") ~= false
            and state.IsAlive()
            and not a10.HudHidden
            and not state.Watching()
    end

    local function drawsDone()
        --[[
          name: drawsDone
          line: 305
          upvalues:
            kindsMask (ref, index: 1)
        ]]
        return (bit32.extract(kindsMask, 26, 2))
    end

    local function learningDraw()
        --[[
          name: learningDraw
          line: 308
          upvalues:
            loaded (ref, index: 1)
            kindsMask (ref, index: 2)
        ]]
        return loaded and bit32.extract(kindsMask, 26, 2) < 3
    end

    local parent2 = ui.new(
        "TextLabel",
        {Name = "DrawHint", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, 92), Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = colors.Void, BackgroundTransparency = 0.35, Text = "HOLD TO DRAW  ·  RELEASE AT FULL POWER", FontFace = fonts.Heavy, TextSize = 17, TextColor3 = colors.Text, Visible = false, ui.Corner(theme.Radius.Pill), (ui.Padding(0, 14, 0, 14)), Parent = a10.Canvas.HUD}
    )
    ui.TextStroke(colors.Void, 1.5, 0.4).Parent = parent2
    local v100 = false
    local on = false
    local timestamp = 0
    local time = 1
    local v104 = 0
    local v105 = 0
    local v106 = nil

    local function hintWanted()
        --[[
          name: hintWanted
          line: 334
          upvalues:
            v100 (ref,  index: 1)
            loaded (ref,  index: 2)
            kindsMask (ref,  index: 3)
            state (copy, index: 4)
            a10 (copy, index: 5)
        ]]
        local v108 = v100
        if v108 then
            local v109 = loaded and bit32.extract(kindsMask, 26, 2) < 3
            return v109
                and state.Get("CombatMode") ~= false
                and state.IsAlive()
                and not a10.HudHidden
                and not state.Watching()
        end

        return v108
    end

    local function paintDrawHint()
        --[[
          name: paintDrawHint
          line: 337
          upvalues:
            v100 (ref,  index: 1)
            loaded (ref,  index: 2)
            kindsMask (ref,  index: 3)
            state (copy, index: 4)
            a10 (copy, index: 5)
            on (ref,  index: 6)
            v104 (ref,  index: 7)
            v105 (ref,  index: 8)
            colors (copy, index: 9)
            timestamp (ref,  index: 10)
            time (ref,  index: 11)
            v106 (ref,  index: 12)
            parent2 (copy, index: 13)
            ui (copy, index: 14)
        ]]
        local timestamp2 = os.clock()
        local v112 = v100
        if v112 then
            local v113 = loaded and bit32.extract(kindsMask, 26, 2) < 3
            v112 = v113
                and state.Get("CombatMode") ~= false
                and state.IsAlive()
                and not a10.HudHidden
                and not state.Watching()
        end

        v112 = v112 and (on or timestamp2 < v104 or timestamp2 < v105)
        local text = "HOLD TO DRAW  ·  RELEASE AT FULL POWER"
        local v115 = colors.Text

        if on and time <= timestamp2 - timestamp then
            text = "RELEASE NOW"
            v115 = colors.Gold
        elseif timestamp2 < v105 and v106 then
            text = v106
            v115 = colors.Warning
        end

        if parent2.Text ~= text then
            parent2.Text = text

            if v112 then
                ui.Pop(parent2, 1.12)
            end
        end

        parent2.TextColor3 = v115

        if v112 and not parent2.Visible then
            parent2.Visible = true
            ui.Pop(parent2, 1.1)
        elseif not v112 then
            parent2.Visible = false
        end

        local newUDim2 = UDim2.new
        local v117 = ui.Compact and 70 or 92
        parent2.Position = newUDim2(0.5, 0, 0.5, v117)
    end

    local function onView(a119, a120)
        --[[
          name: onView
          line: 361
          upvalues:
            v100 (ref,  index: 1)
            on (ref,  index: 2)
            timestamp (ref,  index: 3)
            time (ref,  index: 4)
            loaded (ref,  index: 5)
            kindsMask (ref,  index: 6)
            state (copy, index: 7)
            a10 (copy, index: 8)
            v104 (ref,  index: 9)
            v105 (ref,  index: 10)
            v106 (ref,  index: 11)
            paintDrawHint (copy, index: 12)
        ]]
        if not v100 then
            on = false
            return
        end

        if a119 == "Draw" then
            on = a120 ~= nil and a120.on == true

            if on then
                timestamp = os.clock()

                if not a120 or type(a120.time) ~= "number" then
                    time = 1.1
                else
                    time = a120.time
                end
            end
        elseif a119 == "Release" then
            local charge
            on = false

            if a120 then
                if type(a120.charge) ~= "number" then
                    charge = 0
                else
                    charge = a120.charge
                end
            else
                charge = 0
            end

            local v122 = loaded and bit32.extract(kindsMask, 26, 2) < 3
            if not v122 then
                return
            end

            if not (0.999 <= charge) then
                v106 = "TOO EARLY  ·  HOLD UNTIL FULLY DRAWN"
                v105 = os.clock() + 2.5
                v104 = os.clock() + 2.5
            else
                kindsMask = bit32.replace(kindsMask, bit32.extract(kindsMask, 26, 2) + 1, 26, 2)
                local v123 = kindsMask

                if not state.Mock then
                    local v124 = "tutKinds"
                    task.spawn(
                        function()
                            --[[
                              line: 113
                              upvalues:
                                a10 (copy, index: 1)
                                v124 (copy, index: 2)
                                v123 (copy, index: 3)
                            ]]
                            a10.Remotes.Invoke("ProfileAction", "SetSetting", v124, v123)
                        end
                    )
                end

                v104 = 0
                v105 = 0
            end
        end

        paintDrawHint()
    end

    task.spawn(
        function()
            --[[
              line: 390
              upvalues:
                localPlayer (copy, index: 1)
                onView (copy, index: 2)
            ]]
            local instance = localPlayer:WaitForChild("PlayerScripts", 30)
            instance = instance and instance:WaitForChild("Combat", 30)
            local controller = instance and instance:WaitForChild("Controller", 30)

            if controller and controller:IsA("ModuleScript") then
                local success, result = pcall(require, controller)

                if success and type(result) == "table" and type(result.OnViewEvent) == "function" then
                    result.OnViewEvent(onView)
                end
            end
        end
    )

    a10.HeldWeaponChanged:Connect(
        function(a129)
            --[[
              line: 402
              upvalues:
                v100 (ref,  index: 1)
                on (ref,  index: 2)
                loaded (ref,  index: 3)
                kindsMask (ref,  index: 4)
                v104 (ref,  index: 5)
                v105 (ref,  index: 6)
                paintDrawHint (copy, index: 7)
            ]]
            local v130 = v100
            v100 = a129 == "longbow"
            on = false

            if v100 and not v130 then
                local v131 = loaded and bit32.extract(kindsMask, 26, 2) < 3
                if v131 then
                    v104 = os.clock() + 8
                    v105 = 0
                end
            end

            paintDrawHint()
        end
    )

    local v132 = false
    local position = nil
    local timestamp2 = os.clock()

    local function planarSpeed()
        --[[
          name: planarSpeed
          line: 419
          upvalues:
            localPlayer (copy, index: 1)
            position (ref,  index: 2)
            timestamp2 (ref,  index: 3)
        ]]
        local instance = localPlayer.Character
        instance = instance and instance:FindFirstChild("HumanoidRootPart")
        local timestamp = os.clock()

        if not instance or not instance:IsA("BasePart") then
            position = nil
            return 0
        end

        local position2 = instance.Position
        local v139 = 0

        if position and timestamp2 < timestamp then
            v139 = ((position2 - position) * Vector3.new(1, 0, 1)).Magnitude / (timestamp - timestamp2)

            if 120 < v139 then
                v139 = 0
            end
        end

        position = position2
        timestamp2 = timestamp

        return v139
    end

    local v140 = 0
    local timestamp3 = -math.huge

    local function threwHatchet()
        --[[
          name: threwHatchet
          line: 442
          upvalues:
            kindsMask (ref, index: 1)
        ]]
        return (bit32.btest(kindsMask, 33554432))
    end

    local v143 = nil

    local function setTouchNudge(nudge)
        --[[
          name: setTouchNudge
          line: 446
          upvalues:
            v143 (ref,  index: 1)
            localPlayer (copy, index: 2)
        ]]
        if nudge == v143 then
            return
        end

        local instance = localPlayer:FindFirstChildOfClass("PlayerGui")
        instance = instance and instance:FindFirstChild("CombatTouch")

        if instance then
            v143 = nudge
            instance:SetAttribute("Nudge", nudge)
        end
    end

    ui.Every(
        parent,
        0.1,
        function()
            --[[
              line: 457
              upvalues:
                localPlayer (copy, index: 1)
                v73 (ref,  index: 2)
                loaded (ref,  index: 3)
                kindsMask (ref,  index: 4)
                state (copy, index: 5)
                a10 (copy, index: 6)
                paintDrawHint (copy, index: 7)
                ui (copy, index: 8)
                parent2 (copy, index: 9)
                on (ref,  index: 10)
                v143 (ref,  index: 11)
                v72 (copy, index: 12)
                parent (copy, index: 13)
                layout (copy, index: 14)
                v74 (ref,  index: 15)
                v100 (ref,  index: 16)
                colors (copy, index: 17)
                theme (copy, index: 18)
                v31 (ref,  index: 19)
                matchesSeen (ref,  index: 20)
                planarSpeed (copy, index: 21)
                v140 (ref,  index: 22)
                timestamp3 (ref,  index: 23)
                ui2 (copy, index: 24)
                v132 (ref,  index: 25)
                v54 (copy, index: 26)
            ]]
            local nudge
            local model = localPlayer.Character
            model = model and model:FindFirstChildOfClass("Tool")
            local model2 = if model and model:IsA("Tool") then model else nil
            local v150 = v73 == "Hatchets" and model2 ~= nil
            local thrown = v150 and model2:GetAttribute("Thrown") == true
            local landed = thrown and model2:GetAttribute("Landed") == true

            if thrown and loaded and not bit32.btest(kindsMask, 33554432) then
                kindsMask = bit32.bor(kindsMask, 33554432)
                local v153 = kindsMask

                if not state.Mock then
                    local v154 = "tutKinds"
                    task.spawn(
                        function()
                            --[[
                              line: 113
                              upvalues:
                                a10 (copy, index: 1)
                                v154 (copy, index: 2)
                                v153 (copy, index: 3)
                            ]]
                            a10.Remotes.Invoke("ProfileAction", "SetSetting", v154, v153)
                        end
                    )
                end
            end

            paintDrawHint()
            local v155 = ui.Touch and parent2.Visible and not on
            local v156
            local v157, v158 = false, false

            if ui.Touch then
                if v150 then
                    if thrown then
                        v158 = true
                    elseif loaded then
                        if bit32.btest(kindsMask, 33554432) then
                            v158 = true
                        else
                            v156 = false

                            if state.Get("CombatMode") ~= false then
                                v156 = state.IsAlive()

                                if v156 then
                                    v156 = not a10.HudHidden
                                    v156 = v156 and not state.Watching()
                                end
                            end

                            v157 = true
                        end
                    else
                        v158 = true
                    end
                else
                    v158 = true
                end
            else
                v158 = true
            end

            if v157 then
                if v156 then
                    nudge = "Secondary"
                else
                    v158 = true
                end
            end

            if v158 then
                if v155 then
                    nudge = "Attack"
                else
                    nudge = nil
                end
            end

            if nudge ~= v143 then
                local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")

                if const combatTouch = playerGui and playerGui:FindFirstChild("CombatTouch") then
                    v143 = nudge
                    combatTouch:SetAttribute("Nudge", nudge)
                end
            end

            local visible = not ui.Touch
            if visible then
                local v162 = state.Get("CombatMode") ~= false
                    and state.IsAlive()
                    and not a10.HudHidden
                    and not state.Watching()
                visible = v162 and 0 < #v72 and model2 ~= nil
            end

            parent.Visible = visible

            if visible then
                layout()
                local ammo = model2:GetAttribute("Ammo")
                local maxAmmo = model2:GetAttribute("MaxAmmo")
                local reloading = model2:GetAttribute("Reloading") == true
                local v166 = type(ammo) == "number" and type(maxAmmo) == "number" and 0 < maxAmmo and ammo <= 0
                local v167 = os.clock() < v74
                local v168, reloading2

                for _, v171 in v72 do
                    local v172
                    local v173 = false

                    if v171.act.reload ~= true then
                        v173 = true
                    else
                        v168 = v166

                        if v168 then
                            v172 = v168
                        else
                            reloading2 = reloading

                            if reloading2 then
                                v172 = reloading2
                            else
                                v173 = true
                            end
                        end
                    end

                    if v173 then
                        v172 = false

                        if v171.act.hatchet == true then
                            v172 = landed
                        end
                    end

                    local groupTransparency = not v167 and not v172 and 0.45 or 0
                    local capFade = 0

                    if v171.act.key == "M1" and v73 == "Bow" then
                        local v176 = v100 and loaded and bit32.extract(kindsMask, 26, 2) < 3
                        v171.label.Text = v176 and "hold to draw" or v171.act.label

                        if v176 then
                            groupTransparency = 0
                        end
                    end

                    if v171.act.hatchet then
                        if thrown and not landed then
                            groupTransparency = 0.7
                            capFade = 0.75
                        elseif thrown then
                            capFade = 1
                        elseif loaded and not bit32.btest(kindsMask, 33554432) then
                            groupTransparency = 0
                        end

                        v171.label.Text = landed and "pick up" or "throw"
                        v171.label.TextColor3 = if landed then colors.Warning else colors.Text
                    end

                    if 0.01 < math.abs(v171.group.GroupTransparency - groupTransparency) then
                        ui.Tween(v171.group, theme.Tween.Smooth, {GroupTransparency = groupTransparency})
                    end

                    if capFade ~= v171.capFade then
                        v171.capFade = capFade
                        ui.SetCapFade(v171.cap, capFade)
                    end

                    if v171.act.reload then
                        v171.label.Text = reloading and "reloading" or "reload"
                        v171.label.TextColor3 = if v172 then colors.Warning else colors.Text
                    end
                end
            end

            local v177 = loaded and (if state.InMatch() then v31 else matchesSeen < 3)
            local v178
            local v179
            local v180, v181, v182, v183 = false, false, false, false
            local v184 = planarSpeed()
            local v185 = false

            if v177 then
                if ui.Touch then
                    v183 = true
                else
                    v178 = false

                    if state.Get("CombatMode") ~= false then
                        v178 = state.IsAlive()

                        if v178 then
                            v178 = not a10.HudHidden
                            v178 = v178 and not state.Watching()
                        end
                    end

                    v180 = true
                end
            else
                v183 = true
            end

            if v180 then
                if v178 then
                    local character = localPlayer.Character

                    if not (12 < v184) then
                        v181 = true
                    elseif character then
                        if character:GetAttribute("Sliding") == true then
                            v181 = true
                        else
                            v179 = v140 + 1
                            v182 = true
                        end
                    else
                        v181 = true
                    end
                else
                    v183 = true
                end
            end

            if v181 then
                v179 = 0
                v182 = true
            end

            if v182 then
                v140 = v179

                if 3 <= v140 then
                    timestamp3 = os.clock()
                end

                v185 = os.clock() - timestamp3 < 1.5
            end

            if v183 then
                v140 = 0
            end

            ui2.Visible = not ui.Touch
                and state.Get("CombatMode") ~= false
                and state.IsAlive()
                and not a10.HudHidden
                and not state.Watching()

            if v185 ~= v132 then
                local groupTransparency
                v132 = v185
                local tween = ui.Tween
                local group = v54.group
                local smooth = theme.Tween.Smooth
                local v191 = {}

                if v185 then
                    groupTransparency = 0.35
                else
                    groupTransparency = 1
                end

                v191.GroupTransparency = groupTransparency
                tween(group, smooth, v191)
            end
        end
    )

    a10.Debug.tutorial = function(a192)
        --[[
          line: 541
          upvalues:
            kindsMask (ref,  index: 1)
            matchesSeen (ref,  index: 2)
            state (copy, index: 3)
            a10 (copy, index: 4)
            loaded (ref,  index: 5)
            v73 (ref,  index: 6)
            v72 (copy, index: 7)
            parent2 (copy, index: 8)
            on (ref,  index: 9)
        ]]
        if a192 == "reset" then
            kindsMask = 0
            matchesSeen = 0

            if not state.Mock then
                local v193 = "tutKinds"
                local v194 = 0
                task.spawn(
                    function()
                        --[[
                          line: 113
                          upvalues:
                            a10 (copy, index: 1)
                            v193 (copy, index: 2)
                            v194 (copy, index: 3)
                        ]]
                        a10.Remotes.Invoke("ProfileAction", "SetSetting", v193, v194)
                    end
                )
            end

            if not state.Mock then
                local v195 = "tutMatches"
                local v196 = 0
                task.spawn(
                    function()
                        --[[
                          line: 113
                          upvalues:
                            a10 (copy, index: 1)
                            v195 (copy, index: 2)
                            v196 (copy, index: 3)
                        ]]
                        a10.Remotes.Invoke("ProfileAction", "SetSetting", v195, v196)
                    end
                )
            end

            return true
        end

        local text

        if a192 == "draws" then
            kindsMask = bit32.replace(kindsMask, 0, 26, 2)
            local v198 = kindsMask

            if not state.Mock then
                local v199 = "tutKinds"
                task.spawn(
                    function()
                        --[[
                          line: 113
                          upvalues:
                            a10 (copy, index: 1)
                            v199 (copy, index: 2)
                            v198 (copy, index: 3)
                        ]]
                        a10.Remotes.Invoke("ProfileAction", "SetSetting", v199, v198)
                    end
                )
            end
        end

        local v200 = {kindsMask = kindsMask, matchesSeen = matchesSeen, loaded = loaded, kind = v73, rows = #v72, draws = bit32.extract(kindsMask, 26, 2)}

        if parent2.Visible then
            text = parent2.Text
            text = text or false
        else
            text = false
        end

        v200.drawHint = text
        v200.drawing = on

        return v200
    end

    a10.Debug.hints = function(key)
        --[[
          line: 556
          upvalues:
            v9 (copy, index: 1)
            rebuild (copy, index: 2)
            emphasize (copy, index: 3)
            v72 (copy, index: 4)
            v73 (ref,  index: 5)
            parent (copy, index: 6)
            ui2 (copy, index: 7)
            kindsMask (ref,  index: 8)
            v143 (ref,  index: 9)
        ]]
        if type(key) == "string" and v9[key] then
            rebuild(key)
            emphasize(key)

            return true
        end

        local texts = {}

        for _, v204 in v72 do
            table.insert(texts, {key = v204.act.key, label = v204.label.Text, transparency = v204.group.GroupTransparency, capFade = v204.capFade})
        end

        return {kind = v73, rows = #v72, visible = parent.Visible, slide = ui2.Visible, texts = texts, threwHatchet = bit32.btest(kindsMask, 33554432), nudge = v143
            or false}
    end
end

return v3