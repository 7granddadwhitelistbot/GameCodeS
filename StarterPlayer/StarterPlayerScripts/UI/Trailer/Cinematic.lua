local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local workspace = game:GetService("Workspace")
local contentProvider = game:GetService("ContentProvider")
local Ease = require(script.Parent:WaitForChild("Ease"))
local Stage = require(script.Parent:WaitForChild("Stage"))
local Look = require(script.Parent:WaitForChild("Look"))
local Snow = require(script.Parent:WaitForChild("Snow"))
local Fx = require(script.Parent:WaitForChild("Fx"))
local Actors = require(script.Parent:WaitForChild("Actors"))
local Titles = require(script.Parent:WaitForChild("Titles"))
local v13 = {}
local cue = Ease.CUE
local localPlayer = players.LocalPlayer
local v16 = {{name = "Night", from = 0, to = cue.pass}, {name = "Pass", from = cue.pass, to = cue.crates}, {name = "Crates", from = cue.crates, to = cue.duo}, {name = "Duo", from = cue.duo, to = cue.ranked}, {name = "Ranked", from = cue.ranked, to = cue.final}, {name = "Finale", to = math.huge, from = cue.final}}
local v17 = {"katana_rime", "blunderbuss_glacier", "musket_winter_wolf", "scythe_yule_goat"}
local v18 = {High = 1, Medium = 0.7, Low = 0.4}
local v19 = nil
local v20 = {}
local v21 = nil
local v22 = nil
local v23 = {}
local v24 = {}
local v25 = CFrame.identity
local v26 = 70
local v27 = {}
local v28 = nil
local v29 = nil

local function scenesFolder()
    --[[
      name: scenesFolder
      line: 65
    ]]
    return script.Parent:FindFirstChild("Scenes")
end

local function loadScene(childName: string)
    --[[
      name: loadScene
      line: 70
    ]]
    local scenes = script.Parent:FindFirstChild("Scenes")
    local child = scenes and scenes:FindFirstChild(childName)

    if not child or not child:IsA("ModuleScript") then
        return nil
    end

    local success, result = pcall(require, child)
    if not success then
        warn("[Trailer] scene " .. childName .. " failed to load: " .. tostring(result))
        return nil
    end

    if type(result) == "table" and type(result.render) == "function" then
        return result
    end

    return nil
end

local function quality()
    --[[
      name: quality
      line: 87
      upvalues:
        localPlayer (copy, index: 1)
        v18 (copy, index: 2)
    ]]
    local combatQualityLevel
    local playerScripts = localPlayer:FindFirstChildOfClass("PlayerScripts")
    local combatQualityLevel2 = playerScripts and playerScripts:GetAttribute("CombatQualityLevel")

    if type(combatQualityLevel2) ~= "string" then
        combatQualityLevel = "High"
    else
        combatQualityLevel = combatQualityLevel2
    end

    return v18[combatQualityLevel] or 1
end

function v13.Preload(a41)
    --[[
      name: Preload
      line: 93
      upvalues:
        Stage (copy, index: 1)
        v17 (copy, index: 2)
        replicatedStorage (copy, index: 3)
        Look (copy, index: 4)
        v16 (copy, index: 5)
        loadScene (copy, index: 6)
        contentProvider (copy, index: 7)
    ]]
    pcall(
        function()
            --[[
              line: 96
              upvalues:
                Stage (copy, index: 1)
            ]]
            local News = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("News"))
            local localPlayer = game:GetService("Players").LocalPlayer
            local news = localPlayer:GetAttribute("News")

            if news == News.CURRENT then
                Stage.RequestKit()
                return
            end

            task.delay(20, Stage.RequestKit)
        end
    )

    pcall(
        function()
            --[[
              line: 105
              upvalues:
                a41 (copy, index: 1)
                v17 (copy, index: 2)
            ]]
            local weaponIcon = a41 and a41.WeaponIcon

            if weaponIcon and type(weaponIcon.PreloadSkins) == "function" then
                weaponIcon.PreloadSkins(v17)
            end
        end
    )

    pcall(
        function()
            --[[
              line: 111
              upvalues:
                replicatedStorage (copy, index: 1)
            ]]
            local SkinFxRender = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("SkinFxRender"))
            SkinFxRender.Preload("winterWolf")
            SkinFxRender.Preload("yuleGoat")
        end
    )

    pcall(Look.Preload)
    local contentIdList = {}
    local v48 = {}

    for _, v50 in v16 do
        local v51 = loadScene(v50.name)

        if v51 and type(v51.preload) == "table" then
            for _, text in v51.preload do
                if type(text) == "string" then
                    if string.find(text, "^rbxasset") then
                        table.insert(contentIdList, text)
                    else
                        table.insert(v48, text)
                    end
                end
            end
        end
    end

    if 0 < #v48 then
        pcall(
            function()
                --[[
                  line: 134
                  upvalues:
                    a41 (copy, index: 1)
                    v48 (copy, index: 2)
                ]]
                a41.WeaponIcon.PreloadSkins(v48)
            end
        )
    end

    if 0 < #contentIdList then
        task.spawn(
            function()
                --[[
                  line: 139
                  upvalues:
                    contentProvider (copy, index: 1)
                    contentIdList (copy, index: 2)
                ]]
                pcall(
                    function()
                        --[[
                          line: 140
                          upvalues:
                            contentProvider (copy, index: 1)
                            contentIdList (copy, index: 2)
                        ]]
                        contentProvider:PreloadAsync(contentIdList)
                    end
                )
            end
        )
    end
end

local function applyCamera()
    --[[
      name: applyCamera
      line: 147
      upvalues:
        workspace (copy, index: 1)
        v25 (ref,  index: 2)
        v26 (ref,  index: 3)
    ]]
    local camera = workspace.CurrentCamera
    if not camera then
        return
    end

    if camera.CameraType ~= Enum.CameraType.Scriptable then
        camera.CameraType = Enum.CameraType.Scriptable
    end

    camera.CFrame = v25

    if camera.FieldOfView ~= v26 then
        camera.FieldOfView = v26
    end
end

local function canOpen(ctx)
    --[[
      name: canOpen
      line: 161
      upvalues:
        localPlayer (copy, index: 1)
    ]]
    if localPlayer:GetAttribute("State") == "Match" then
        return false
    end

    local state = ctx and ctx.State

    if state and type(state.InMatch) == "function" then
        local success, result = pcall(state.InMatch)
        if success then
            if result then
                return false
            end
        end
    end

    local character = localPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    return humanoid ~= nil
        and humanoid.RigType == Enum.HumanoidRigType.R15
        and character ~= nil
        and character:FindFirstChild("HumanoidRootPart") ~= nil
end

function v13.Open(ctx, a64)
    --[[
      name: Open
      line: 177
      upvalues:
        Stage (copy, index: 1)
        v13 (copy, index: 2)
        canOpen (copy, index: 3)
        workspace (copy, index: 4)
        localPlayer (copy, index: 5)
        v18 (copy, index: 6)
        Fx (copy, index: 7)
        v23 (copy, index: 8)
        v24 (copy, index: 9)
        v19 (ref,  index: 10)
        Actors (copy, index: 11)
        Snow (copy, index: 12)
        Titles (copy, index: 13)
        Look (copy, index: 14)
        v20 (copy, index: 15)
        v16 (copy, index: 16)
        loadScene (copy, index: 17)
        v21 (ref,  index: 18)
        v22 (ref,  index: 19)
        v28 (ref,  index: 20)
        v25 (ref,  index: 21)
        v26 (ref,  index: 22)
        runService (copy, index: 23)
        applyCamera (copy, index: 24)
        v27 (copy, index: 25)
    ]]
    local v65
    pcall(Stage.RequestKit)
    v13.Close()

    if type(a64) ~= "table" then
        v65 = {}
    else
        v65 = a64
    end

    if v65.flat == true or not canOpen(ctx) or not v65.canvas then
        return false
    end

    local v66
    local camera = workspace.CurrentCamera
    local ui = ctx and ctx.UI
    local v69 = {t = 0, dt = 0, jumped = true, ctx = ctx, mode = v65.mode or "play", setAt = Stage.SET_AT, camStart = camera.CFrame, fovStart = camera.FieldOfView, canvas = v65.canvas}
    local compact = ui and ui.Compact
    v69.compact = compact == true
    local v71 = localPlayer:FindFirstChildOfClass("PlayerScripts")
    v71 = v71 and v71:GetAttribute("CombatQualityLevel")

    if type(v71) ~= "string" then
        v66 = "High"
    else
        v66 = v71
    end

    v69.quality = v18[v66] or 1
    v69.notice = v65.notice
    v69.at = Fx.at
    v69.sound = Fx.sound
    v69.slowmo = Fx.slowmo

    function v69.shake(value, key)
        --[[
          name: shake
          line: 202
          upvalues:
            v23 (copy, index: 1)
            v24 (copy, index: 2)
        ]]
        if v23[key] ~= value then
            v23[key] = value
            table.clear(v24)

            for at, k in v23 do
                table.insert(v24, {at = at, k = k})
            end
        end
    end

    local success, result = pcall(
        function()
            --[[
              line: 212
              upvalues:
                v69 (copy, index: 1)
                Stage (copy, index: 2)
                v19 (ref,  index: 3)
                Actors (copy, index: 4)
                Snow (copy, index: 5)
                Titles (copy, index: 6)
                Fx (copy, index: 7)
                Look (copy, index: 8)
            ]]
            local root, fx = Stage.Root()
            v69.root = root
            v69.fx = fx
            v19 = v69
            v69.lobbyAt = Stage.LobbySpot()
            v69.me = Actors.Me(v69)

            if not v69.me then
                error("no avatar clone")
            end

            Stage.BuildClearing(v69)
            Snow.Build(v69)
            Titles.Open(v69)
            Fx.Open(v69)
            Stage.Takeover(v69)
            Look.Open(v69)
        end
    )

    if not success then
        warn("[Trailer] the 3D film could not open, the 2D trailer plays: " .. tostring(result))
        v19 = v69
        v13.Close()

        return false
    end

    table.clear(v20)

    for _, v81 in v16 do
        local scene = loadScene(v81.name)
        local v83 = {flat = true, built = false, name = v81.name, from = v81.from, to = v81.to, scene = scene}

        if scene then
            local v84 = tonumber(scene.from) or v81.from
            v83.from = v84
            local v85 = tonumber(scene.to) or v81.to
            v83.to = v85

            if scene.flat ~= true then
                local success2 = true
                local result2 = nil

                if type(scene.build) == "function" then
                    success2, result2 = pcall(scene.build, v69)
                end

                v83.built = true

                if success2 then
                    v83.flat = false
                else
                    warn("[Trailer] scene " .. v81.name .. " build failed, it plays flat: " .. tostring(result2))

                    if type(scene.cleanup) == "function" then
                        pcall(scene.cleanup, v69)
                    end

                    v83.built = false
                end
            end
        end

        table.insert(v20, v83)
    end

    v21 = nil
    v22 = nil
    v28 = nil
    table.clear(v23)
    table.clear(v24)
    local camStart = v69.camStart
    local fovStart = v69.fovStart
    v25 = camStart
    v26 = fovStart
    pcall(
        function()
            --[[
              line: 266
              upvalues:
                runService (copy, index: 1)
                applyCamera (copy, index: 2)
            ]]
            runService:BindToRenderStep("TrailerCam", Enum.RenderPriority.Camera.Value + 10, applyCamera)
        end
    )
    table.insert(
        v27,
        localPlayer.CharacterRemoving:Connect(
            function()
                --[[
                  line: 269
                  upvalues:
                    v13 (copy, index: 1)
                ]]
                v13.Close()
            end
        )
    )
    workspace:SetAttribute("TrailerOn", true)

    table.insert(
        v27,
        localPlayer:GetAttributeChangedSignal("State"):Connect(
            function()
                --[[
                  line: 274
                  upvalues:
                    localPlayer (copy, index: 1)
                    v13 (copy, index: 2)
                ]]
                if localPlayer:GetAttribute("State") == "Match" then
                    v13.Close()
                end
            end
        )
    )

    return true
end

function v13.Active()
    --[[
      name: Active
      line: 282
      upvalues:
        v19 (ref, index: 1)
    ]]
    return v19 ~= nil
end

local function entryAt(a91)
    --[[
      name: entryAt
      line: 286
      upvalues:
        v20 (copy, index: 1)
    ]]
    for _, v93 in v20 do
        if v93.from <= a91 and a91 < v93.to then
            return v93
        end
    end

    if a91 < 0 then
        return v20[1]
    end

    return v20[#v20]
end

function v13.IsFlat(a94)
    --[[
      name: IsFlat
      line: 295
      upvalues:
        v19 (ref,  index: 1)
        v20 (copy, index: 2)
    ]]
    local v95

    if not v19 then
        return true
    end

    do
        local v96 = true

        for _, v98 in v20 do
            if v98.from <= a94 and a94 < v98.to then
                v95 = v98
                v96 = false
                break
            end
        end

        if v96 then
            v95 = if a94 < 0 then v20[1] else v20[#v20]
        end
    end

    local flat = true

    if v95 ~= nil then
        flat = v95.flat == true
    end

    return flat
end

local function idleShot(t)
    --[[
      name: idleShot
      line: 304
      upvalues:
        v19 (ref,  index: 1)
        Actors (copy, index: 2)
        Ease (copy, index: 3)
    ]]
    local me = v19.me
    local v103 = v19.setAt * CFrame.new(0, 0, 6)

    if me then
        Actors.Arm(me, nil)
        Actors.Place(me, v103)
        Actors.Pose(me, "idle", Ease.still((math.max(t, 0))))
        Actors.Visible(me, true)
    end

    local v104 = 0.4 + 0.11 * Ease.still((math.max(t, 0)))
    local v105 = v103.Position + Vector3.new(0, 2.5999999046325684, 0)
    local v106 = v105 + Vector3.new(math.sin(v104) * 12, 1.4, math.cos(v104) * 12)

    return {fov = 45, cf = CFrame.lookAt(v106, v105)}
end

local function setShown(shown, a109: boolean)
    --[[
      name: setShown
      line: 319
      upvalues:
        v19 (ref, index: 1)
    ]]
    if shown and not shown.flat and shown.scene and type(shown.scene.show) == "function" then
        local success, result = pcall(shown.scene.show, v19, a109)
        if not success then
            warn("[Trailer] scene " .. shown.name .. " show: " .. tostring(result))
        end
    end
end

function v13.Render(t)
    --[[
      name: Render
      line: 328
      upvalues:
        v19 (ref,  index: 1)
        v22 (ref,  index: 2)
        Fx (copy, index: 3)
        Titles (copy, index: 4)
        Look (copy, index: 5)
        Stage (copy, index: 6)
        v20 (copy, index: 7)
        v21 (ref,  index: 8)
        setShown (copy, index: 9)
        idleShot (copy, index: 10)
        v25 (ref,  index: 11)
        v26 (ref,  index: 12)
        v29 (ref,  index: 13)
        Ease (copy, index: 14)
        v24 (copy, index: 15)
        workspace (copy, index: 16)
        Snow (copy, index: 17)
    ]]
    local success, v114
    local v115
    local v116 = v19
    if not v116 then
        return
    end

    local dt = not v22 and 0 or t - v22
    local jumped = v22 == nil or dt < -1e-04 or 0.25 < dt
    v116.t = t
    v116.dt = dt
    v116.jumped = jumped
    Fx.begin(t, dt, jumped, v116.mode)
    Titles.begin()
    pcall(Look.render, t)
    pcall(Stage.Frame, v116)

    do
        local v119 = true

        for _, v121 in v20 do
            if v121.from <= t and t < v121.to then
                v114 = v121
                v119 = false
                break
            end
        end

        if v119 then
            v114 = if t < 0 then v20[1] else v20[#v20]
        end
    end

    if v114 ~= v21 then
        setShown(v21, false)
        v21 = v114
        setShown(v114, true)
    end

    local v122 = nil

    if v114 then
        local result

        if v114.flat then
            v115 = v122
        else
            success, result = pcall(v114.scene.render, v116, t, t - v114.from)

            if not success or type(result) ~= "table" or typeof(result.cf) ~= "CFrame" then
                local warn = warn
                local name = v114.name
                local v126 = success and "no shot" or result
                warn("[Trailer] scene " .. name .. " render failed, it plays flat from now: " .. tostring(v126))
                setShown(v114, false)
                v114.flat = true
                v114.broken = true
                v115 = v122
            else
                v115 = result
            end
        end
    else
        v115 = v122
    end

    if not v115 then
        local result
        success, result = pcall(idleShot, t)

        if success then
            v115 = result
        else
            v115 = {cf = v25, fov = v26}
        end
    end

    v29 = v115
    local v128 = Ease.frozen(t)
    if v128 then
        Fx.slowmo(0)
    end

    local v129 = if v128 then CFrame.identity else Ease.shake(t, v24)
    v25 = v115.cf * v129
    v26 = math.clamp((tonumber(v115.fov) or 70), 8, 110)

    if const camera = workspace.CurrentCamera then
        if camera.CameraType ~= Enum.CameraType.Scriptable then
            camera.CameraType = Enum.CameraType.Scriptable
        end

        camera.CFrame = v25

        if camera.FieldOfView ~= v26 then
            camera.FieldOfView = v26
        end
    end

    pcall(Look.shot, v115, v116.quality)
    pcall(Snow.render, t, v25)
    Fx.frame(t)
    Titles.render(t)
    v22 = t
end

function v13.SetMode(mode)
    --[[
      name: SetMode
      line: 378
      upvalues:
        v19 (ref,  index: 1)
        Fx (copy, index: 2)
        v28 (ref,  index: 3)
        v22 (ref,  index: 4)
    ]]
    if not v19 then
        return
    end

    v19.mode = mode
    Fx.SetMode(mode)

    if mode ~= "capture" then
        v28 = nil
    else
        v28 = v22 or v19.t
    end
end

function v13.Step(a132: number)
    --[[
      name: Step
      line: 387
      upvalues:
        v19 (ref,  index: 1)
        v13 (copy, index: 2)
        v28 (ref,  index: 3)
        v22 (ref,  index: 4)
        Fx (copy, index: 5)
    ]]
    if not v19 then
        return 0
    end

    if v19.mode ~= "capture" then
        v13.SetMode("capture")
    end

    local v133 = 1 / math.max(1, a132)
    local v134 = v28 or v22 or 0
    v28 = v134 + v133
    Fx.Step(v133)

    return v28
end

function v13.Loaded()
    --[[
      name: Loaded
      line: 401
      upvalues:
        Stage (copy, index: 1)
    ]]
    pcall(Stage.RequestKit)
    return Stage.KitLoaded()
end

function v13.Ready()
    --[[
      name: Ready
      line: 406
      upvalues:
        v19 (ref,  index: 1)
        Fx (copy, index: 2)
        v28 (ref,  index: 3)
        v22 (ref,  index: 4)
    ]]
    if not v19 then
        return true
    end

    return Fx.Ready() and (v28 == nil or v22 == v28)
end

function v13.Cues()
    --[[
      name: Cues
      line: 413
      upvalues:
        Fx (copy, index: 1)
    ]]
    return Fx.Cues()
end

function v13.SceneStart(text: string)
    --[[
      name: SceneStart
      line: 417
      upvalues:
        v20 (copy, index: 1)
        v16 (copy, index: 2)
    ]]
    for _, v137 in v20 do
        if string.lower(v137.name) == string.lower(text) then
            return v137.from
        end
    end

    for _, v139 in v16 do
        if string.lower(v139.name) == string.lower(text) then
            return v139.from
        end
    end

    return nil
end

function v13.State()
    --[[
      name: State
      line: 431
      upvalues:
        v19 (ref,  index: 1)
        v20 (copy, index: 2)
        Fx (copy, index: 3)
        v21 (ref,  index: 4)
        v29 (ref,  index: 5)
        v25 (ref,  index: 6)
        v13 (copy, index: 7)
        Snow (copy, index: 8)
    ]]
    local name

    if not v19 then
        return {active = false}
    end

    local scenes = {}

    for _, v143 in v20 do
        local to
        local v145 = {name = v143.name, from = v143.from}

        if v143.to == math.huge then
            to = "end"
        else
            to = v143.to
        end

        v145.to = to
        v145.flat = v143.flat
        v145.missing = v143.scene == nil
        v145.broken = v143.broken == true
        table.insert(scenes, v145)
    end

    local v146 = false
    local count = 0

    pcall(
        function()
            --[[
              line: 440
              upvalues:
                v19 (ref, index: 1)
                count (ref, index: 2)
            ]]
            for _, descendant in v19.root:GetDescendants() do
                if descendant:IsA("BasePart") then
                    count += 1
                end
            end
        end
    )

    local v150 = Fx.State()
    local v151 = {active = true}

    if v21 then
        name = v21.name

        if not name then
            v146 = true
        end
    else
        v146 = true
    end

    if v146 then
        name = false
    end

    v151.scene = name
    v151.flat = v21 == nil or v21.flat == true
    v151.shot = v29 and {fov = v29.fov, pos = tostring(v25.Position)} or false
    v151.mode = v19.mode
    v151.t = v19.t
    v151.emitters = v150.emitters
    v151.slow = v150.slow
    v151.ready = v13.Ready()
    v151.parts = count
    v151.flakes = Snow.Count()
    v151.quality = v19.quality
    v151.scenes = scenes

    return v151
end

function v13.Close()
    --[[
      name: Close
      line: 465
      upvalues:
        v19 (ref,  index: 1)
        workspace (copy, index: 2)
        v27 (copy, index: 3)
        runService (copy, index: 4)
        v20 (copy, index: 5)
        v21 (ref,  index: 6)
        Stage (copy, index: 7)
        Look (copy, index: 8)
        Titles (copy, index: 9)
        Fx (copy, index: 10)
        Snow (copy, index: 11)
        v22 (ref,  index: 12)
        v28 (ref,  index: 13)
    ]]
    local v152 = v19
    if not v152 then
        return
    end

    v19 = nil
    workspace:SetAttribute("TrailerOn", nil)

    for _, v154 in v27 do
        v154:Disconnect()
    end

    table.clear(v27)
    pcall(
        function()
            --[[
              line: 476
              upvalues:
                runService (copy, index: 1)
            ]]
            runService:UnbindFromRenderStep("TrailerCam")
        end
    )

    for _, v156 in v20 do
        if v156.scene then
            if not v156.built then
                continue
            end

            if v156 == v21 and not v156.flat and type(v156.scene.show) == "function" then
                pcall(v156.scene.show, v152, false)
            end

            if type(v156.scene.cleanup) ~= "function" then
                continue
            end

            local success, result = pcall(v156.scene.cleanup, v152)
            if success then
                continue
            end

            warn("[Trailer] scene " .. v156.name .. " cleanup: " .. tostring(result))
        end
    end

    table.clear(v20)
    v21 = nil
    pcall(Stage.RestoreCamera)
    pcall(Look.Close)
    pcall(Titles.Close)
    pcall(Fx.Close)
    pcall(Snow.Clear)
    pcall(Stage.Teardown, v152)
    v22 = nil
    v28 = nil
end

return v13