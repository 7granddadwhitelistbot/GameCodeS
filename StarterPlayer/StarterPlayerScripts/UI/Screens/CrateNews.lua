local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local News = require(replicatedStorage:WaitForChild("Shared"):WaitForChild("News"))
local parent = script.Parent.Parent
local childName = "CreatorAvatar"
local child = require(parent:WaitForChild(childName))
local CreatorMoves = require(parent:WaitForChild("CreatorMoves"))
local SkinArt = require(parent:WaitForChild("SkinArt"))
local v9 = {}
local v10 = {{0.3, 0.32, 1.1, -38, 5}, {0.78, 0.34, 1.05, -52, 5}, {0.5, 0.76, 0.82, -60, 4}, {0.88, 0.78, 0.8, -30, 4}, {0.54, 0.18, 0.56, -68, 3}, {1, 0.18, 0.52, -35, 3}}

function v9.Init(a11)
    --[[
      name: Init
      line: 33
      upvalues:
        players (copy, index: 1)
        News (copy, index: 2)
        v10 (copy, index: 3)
        SkinArt (copy, index: 4)
        child (copy, index: 5)
        CreatorMoves (copy, index: 6)
    ]]
    local ui = a11.UI
    local theme = a11.Theme
    local state = a11.State
    local colors = theme.Colors
    local menuManager = a11.MenuManager
    local skins = a11.Skins
    local weaponIcon = a11.WeaponIcon
    local data = skins.Data
    local localPlayer = players.LocalPlayer
    local udim2FromOffset = UDim2.fromOffset
    local crate = News.CRATE
    local crate2 = data.Crate(crate.crate)
    if not crate2 then
        return
    end

    local v24 = nil
    local v25 = {}
    local timestamp = 0

    local function close()
        --[[
          name: close
          line: 50
          upvalues:
            menuManager (copy, index: 1)
        ]]
        menuManager.Close("CrateNews")
    end

    local function build()
        --[[
          name: build
          line: 54
          upvalues:
            skins (copy, index: 1)
            crate2 (copy, index: 2)
            v24 (ref,  index: 3)
            ui (copy, index: 4)
            udim2FromOffset (copy, index: 5)
            a11 (copy, index: 6)
            close (copy, index: 7)
            colors (copy, index: 8)
            v25 (copy, index: 9)
            data (copy, index: 10)
            v10 (copy, index: 11)
            timestamp (ref,  index: 12)
            menuManager (copy, index: 13)
        ]]
        local v29 = skins.CrateLook(crate2.id)
        local accent = v29.accent
        v24 = ui.Window({Name = "CrateNews", HeaderHeight = 80, Title = v29.name, Subtitle = string.format("%d signature Tanqr skins", #crate2.skins), Size = udim2FromOffset(900, 600), Parent = a11.Canvas.Menus, OnCloseRequested = close})
        ui.SelectionRing(v24.Root)
        local ui2 = ui.new("Frame", {Name = "Art", BackgroundColor3 = Color3.new(1, 1, 1), ClipsDescendants = true, ui.Corner(14), ui.Gradient(accent:Lerp(colors.Void, 0.3), accent:Lerp(colors.Void, 0.86), 90), (ui.Stroke(accent, 2, 0.25)), Parent = v24.Content})
        v25.art = ui2
        v25.rays = ui.Image(ui.Assets.Fx.Rays, {Name = "Rays", ImageTransparency = 0.78, AnchorPoint = Vector2.new(0.5, 0.5), ImageColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.3), Parent = ui2})
        v25.glow = ui.Image(ui.Assets.Icons.Glow, {Name = "Glow", ImageTransparency = 0.45, AnchorPoint = Vector2.new(0.5, 0.5), ImageColor3 = accent:Lerp(Color3.new(1, 1, 1), 0.4), Parent = ui2})
        ui.Pill("NEW", accent:Lerp(colors.Void, 0.35), {Name = "Tag", Height = 28, TextSize = 14, Transparency = 0, PadX = 12, ZIndex = 8, Position = udim2FromOffset(16, 16), Parent = ui2})
        v25.crateBox = ui.new("Frame", {Name = "CrateBox", BackgroundTransparency = 1, ZIndex = 6, AnchorPoint = Vector2.new(0.5, 1), Parent = ui2})
        local values = table.clone(crate2.skins)

        table.sort(
            values,
            function(left, right)
                --[[
                  line: 82
                  upvalues:
                    data (copy, index: 1)
                ]]
                local v35 = data.Get(left)
                local v36 = data.Get(right)
                local rank = data.Rarity(v35.rarity).rank
                local rank2 = data.Rarity(v36.rarity).rank

                if rank ~= rank2 then
                    return rank2 < rank
                end

                return v35.name < v36.name
            end
        )

        v25.pile = {}

        for valueKey, slot in v10 do
            if const skin = data.Get(values[valueKey]) then
                local frame = ui.new("Frame", {BackgroundTransparency = 1, Name = "Skin" .. valueKey, AnchorPoint = Vector2.new(0.5, 0.5), Rotation = slot[4], ZIndex = slot[5], Parent = ui2})
                table.insert(v25.pile, {frame = frame, skin = skin, slot = slot})
            end
        end

        v25.go = ui.Button({Name = "Go", Text = "SEE THE CRATE  ›", TextSize = 22, Style = "Primary", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1), Parent = v24.Content})

        v25.go.Activated:Connect(
            function()
                --[[
                  line: 96
                  upvalues:
                    timestamp (ref,  index: 1)
                    menuManager (copy, index: 2)
                ]]
                if 0.4 < os.clock() - timestamp then
                    menuManager.Close("CrateNews")
                    task.defer(menuManager.Open, "Shop")
                end
            end
        )
    end

    local function layout()
        --[[
          name: layout
          line: 104
          upvalues:
            ui (copy, index: 1)
            v24 (ref,  index: 2)
            udim2FromOffset (copy, index: 3)
            v25 (copy, index: 4)
            SkinArt (copy, index: 5)
            crate2 (copy, index: 6)
            skins (copy, index: 7)
        ]]
        local maxValue
        local v45
        local v46 = ui.CanvasSize()
        local v47 = ui.TopInset()
        local v48 = ui.Compact or v46.Y - v47 < 600
        local v49 = v46.X - 24
        local maxValue2 = v48 and 760 or 900
        local flooredValue = math.floor((math.clamp(v49, 420, maxValue2)))
        local v52 = v46.Y - v47 - 12

        if v48 then
            maxValue = 440
        else
            maxValue = 600
        end

        local flooredValue2 = math.floor((math.clamp(v52, 320, maxValue)))
        v24.Holder.Size = udim2FromOffset(flooredValue, flooredValue2)

        if v48 then
            v45 = 52
        else
            v45 = 62
        end

        local v54 = flooredValue - 44
        local v55 = ((flooredValue2 - 80) - 32) - v45 - 14
        v25.go.Instance.Size = udim2FromOffset(math.min(v54, 420), v45)
        v25.art.Size = udim2FromOffset(v54, v55)
        local flooredValue3 = math.floor(v54 * 0.27)

        if v25.avatar then
            v25.avatar.Frame.AnchorPoint = Vector2.new(0.5, 1)
            v25.avatar.Frame.Size = udim2FromOffset(math.floor(v55 * 2.3), (math.floor(v55 * 1.12)))
            v25.avatar.Frame.Position = udim2FromOffset(flooredValue3, v55)
        end

        v25.rays.Size = udim2FromOffset(v55 * 2.4, v55 * 2.4)
        v25.rays.Position = udim2FromOffset(flooredValue3, (math.floor(v55 * 0.45)))
        v25.glow.Size = udim2FromOffset(math.floor(v55 * 1.7), (math.floor(v55 * 1.5)))
        v25.glow.Position = v25.rays.Position
        local size = math.floor((math.clamp(v55 * 0.42, 80, 190)))
        v25.crateBox.Size = udim2FromOffset(size, size)
        v25.crateBox.Position = udim2FromOffset(math.floor(flooredValue3 + (v55 * 0.46)), v55 - 6)

        if v25.crateArt then
            v25.crateArt.Frame:Destroy()
        end

        v25.crateArt = SkinArt.Crate({ZIndex = 6, Crate = crate2, Accent = skins.CrateLook(crate2.id).accent, Size = size, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = v25.crateBox})
        local v58 = flooredValue3 + v55 * 0.66
        local v59 = v54 - v58 - v55 * 0.1
        local v60 = math.min(v55 * 0.52, v59 * 0.66)

        for _, v62 in v25.pile do
            local flooredValue4 = math.floor(v60 * v62.slot[3])
            v62.frame.Size = udim2FromOffset(flooredValue4, flooredValue4)
            v62.frame.Position = udim2FromOffset(math.floor(v58 + (v59 * v62.slot[1])), (math.floor(v55 * v62.slot[2])))
        end

        v24.Refit()
    end

    local function fill()
        --[[
          name: fill
          line: 145
          upvalues:
            v25 (copy, index: 1)
            child (copy, index: 2)
            crate2 (copy, index: 3)
            CreatorMoves (copy, index: 4)
            v24 (ref,  index: 5)
            weaponIcon (copy, index: 6)
            data (copy, index: 7)
        ]]
        if not v25.avatar then
            v25.avatar = child.new(
                v25.art,
                {
                    zIndex = 2,
                    every = 5,
                    yaw = -25,
                    fill = 0.74,
                    top = 0.5,
                    userId = crate2.creatorUserId,
                    weapon = crate2.creatorWeapon,
                    moves = CreatorMoves,
                    ambient = Color3.fromRGB(96, 118, 134),
                    active = (function()
                        --[[
                          name: active
                          line: 157
                          upvalues:
                            v24 (ref, index: 1)
                        ]]
                        return v24.IsOpen
                    end)
                }
            )
        end

        for _, v66 in v25.pile do
            weaponIcon.Set(v66.frame, v66.skin.weapon, {glow = true, glowTransparency = 0.55, outline = false, skin = v66.skin.id, glowColor = data.Rarity(v66.skin.rarity).color})
        end
    end

    local function empty()
        --[[
          name: empty
          line: 166
          upvalues:
            v25 (copy, index: 1)
            weaponIcon (copy, index: 2)
        ]]
        if v25.avatar then
            v25.avatar:Destroy()
            v25.avatar = nil
        end

        for _, v69 in v25.pile do
            weaponIcon.Set(v69.frame, nil)
        end
    end

    menuManager.Register(
        "CrateNews",
        {
            open = (function()
                --[[
                  name: open
                  line: 177
                  upvalues:
                    v24 (ref,  index: 1)
                    build (copy, index: 2)
                    timestamp (ref,  index: 3)
                    a11 (copy, index: 4)
                    fill (copy, index: 5)
                    layout (copy, index: 6)
                    localPlayer (copy, index: 7)
                    crate (copy, index: 8)
                ]]
                if not v24 then
                    build()
                end

                timestamp = os.clock()
                a11.SetHudHidden("CrateNews", true)
                fill()
                layout()
                v24:Open()
                local crateNews = localPlayer:GetAttribute("CrateNews")

                if crateNews == crate.id then
                    a11.Remotes.Fire("NewsAction", "Seen", crate.id)
                end
            end),
            close = (function(a71)
                --[[
                  name: close
                  line: 190
                  upvalues:
                    a11 (copy, index: 1)
                    v24 (ref,  index: 2)
                    empty (copy, index: 3)
                ]]
                a11.SetHudHidden("CrateNews", false)
                v24:Close(a71)
                local taskDelay = task.delay
                local v73 = a71 and 0 or 0.2

                taskDelay(
                    v73,
                    function()
                        --[[
                          line: 194
                          upvalues:
                            v24 (ref,  index: 1)
                            empty (copy, index: 2)
                        ]]
                        if not v24.IsOpen then
                            empty()
                        end
                    end
                )
            end),
            select = (function()
                --[[
                  name: select
                  line: 200
                  upvalues:
                    v25 (copy, index: 1)
                ]]
                if v25.go then
                    return v25.go.Instance
                end

                return nil
            end)
        }
    )

    local function relayout()
        --[[
          name: relayout
          line: 204
          upvalues:
            v24 (ref,  index: 1)
            layout (copy, index: 2)
        ]]
        if v24 and v24.IsOpen then
            layout()
        end
    end

    ui.LayoutChanged:Connect(relayout)
    ui.OnResize(relayout)

    local function wanted()
        --[[
          name: wanted
          line: 213
          upvalues:
            localPlayer (copy, index: 1)
            crate (copy, index: 2)
        ]]
        local crateNews = localPlayer:GetAttribute("CrateNews")
        return crateNews == crate.id
            and (localPlayer:GetAttribute("JoinPopup") == nil or localPlayer:GetAttribute("CrateNewsReplay") == true)
    end

    local function lobbyQuiet()
        --[[
          name: lobbyQuiet
          line: 217
          upvalues:
            state (copy, index: 1)
            menuManager (copy, index: 2)
            localPlayer (copy, index: 3)
            a11 (copy, index: 4)
            skins (copy, index: 5)
            crate2 (copy, index: 6)
        ]]
        if state.InMatch() or menuManager.IsOpen() or time() < 4 or localPlayer.Character == nil then
            return false
        end

        for _, v79 in {"Reveal", "RankUp", "MatchEnd", "Celebrate", "Intro"} do
            if a11.IsHudHiddenFor(v79) then
                return false
            end
        end

        return localPlayer:GetAttribute("News") == nil
            and localPlayer:GetAttribute("WelcomeCard") ~= true
            and localPlayer:GetAttribute("Teleporting") ~= true
            and localPlayer:GetAttribute("Queued") ~= true
            and skins.ShopOn()
            and skins.CrateState(crate2.id) == "open"
            and skins.CanBuyCrate(crate2.id)
            and not skins.Creator(crate2.id)
    end

    local waiting = false

    local function maybeShow()
        --[[
          name: maybeShow
          line: 237
          upvalues:
            waiting (ref,  index: 1)
            localPlayer (copy, index: 2)
            crate (copy, index: 3)
            lobbyQuiet (copy, index: 4)
            child (copy, index: 5)
            crate2 (copy, index: 6)
            weaponIcon (copy, index: 7)
            menuManager (copy, index: 8)
        ]]
        if not waiting then
            local crateNews = localPlayer:GetAttribute("CrateNews")

            if crateNews == crate.id
                and (localPlayer:GetAttribute("JoinPopup") == nil or localPlayer:GetAttribute("CrateNewsReplay") == true)
            then
                waiting = true

                task.spawn(
                    function()
                        --[[
                          line: 242
                          upvalues:
                            localPlayer (copy, index: 1)
                            crate (copy, index: 2)
                            lobbyQuiet (copy, index: 3)
                            child (copy, index: 4)
                            crate2 (copy, index: 5)
                            weaponIcon (copy, index: 6)
                            menuManager (copy, index: 7)
                            waiting (ref,  index: 8)
                        ]]
                        local timestamp
                        local timestamp2 = os.clock()

                        while true do
                            local crateNews = localPlayer:GetAttribute("CrateNews")

                            if crateNews ~= crate.id
                                or localPlayer:GetAttribute("JoinPopup") ~= nil
                                    and localPlayer:GetAttribute("CrateNewsReplay") ~= true
                            then
                                break
                            end

                            if not (os.clock() - timestamp2 < 600) then
                                break
                            end

                            if lobbyQuiet() then
                                if timestamp then
                                    if 1.5 <= os.clock() - timestamp then
                                        localPlayer:SetAttribute("JoinPopup", "CrateNews")
                                        menuManager.Open("CrateNews")
                                        break
                                    end
                                else
                                    timestamp = os.clock()
                                    task.spawn(child.Preload, crate2.creatorUserId, crate2.creatorWeapon)
                                    task.spawn(weaponIcon.PreloadSkins, crate2.skins)
                                end
                            else
                                timestamp = nil
                            end

                            task.wait(0.25)
                        end

                        waiting = false
                    end
                )
            end
        end
    end

    localPlayer:GetAttributeChangedSignal("CrateNews"):Connect(maybeShow)

    if not waiting then
        local crateNews = localPlayer:GetAttribute("CrateNews")

        if crateNews == crate.id
            and (localPlayer:GetAttribute("JoinPopup") == nil or localPlayer:GetAttribute("CrateNewsReplay") == true)
        then
            waiting = true

            task.spawn(
                function()
                    --[[
                      line: 242
                      upvalues:
                        localPlayer (copy, index: 1)
                        crate (copy, index: 2)
                        lobbyQuiet (copy, index: 3)
                        child (copy, index: 4)
                        crate2 (copy, index: 5)
                        weaponIcon (copy, index: 6)
                        menuManager (copy, index: 7)
                        waiting (ref,  index: 8)
                    ]]
                    local timestamp
                    local timestamp2 = os.clock()

                    while true do
                        local crateNews = localPlayer:GetAttribute("CrateNews")

                        if crateNews ~= crate.id
                            or localPlayer:GetAttribute("JoinPopup") ~= nil
                                and localPlayer:GetAttribute("CrateNewsReplay") ~= true
                        then
                            break
                        end

                        if not (os.clock() - timestamp2 < 600) then
                            break
                        end

                        if lobbyQuiet() then
                            if timestamp then
                                if 1.5 <= os.clock() - timestamp then
                                    localPlayer:SetAttribute("JoinPopup", "CrateNews")
                                    menuManager.Open("CrateNews")
                                    break
                                end
                            else
                                timestamp = os.clock()
                                task.spawn(child.Preload, crate2.creatorUserId, crate2.creatorWeapon)
                                task.spawn(weaponIcon.PreloadSkins, crate2.skins)
                            end
                        else
                            timestamp = nil
                        end

                        task.wait(0.25)
                    end

                    waiting = false
                end
            )
        end
    end

    a11.Debug.crateNews = function(a90)
        --[[
          line: 268
          upvalues:
            menuManager (copy, index: 1)
            localPlayer (copy, index: 2)
            waiting (ref,  index: 3)
            lobbyQuiet (copy, index: 4)
        ]]
        if a90 == "open" then
            menuManager.Open("CrateNews")
        elseif a90 == "close" then
            menuManager.Close("CrateNews")
        end

        return {attr = localPlayer:GetAttribute("CrateNews") or false, open = menuManager.IsOpen("CrateNews"), waiting = waiting, joinPopup = localPlayer:GetAttribute("JoinPopup")
            or false, quiet = lobbyQuiet()}
    end
end

return v9