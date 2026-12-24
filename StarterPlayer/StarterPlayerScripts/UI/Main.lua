local v1 = function()
    --[[
      line: 57
    ]]
    return false
end

local timestamp = os.clock()
local players = game:GetService("Players")
local starterGui = game:GetService("StarterGui")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local proximityPromptService = game:GetService("ProximityPromptService")
local guiService = game:GetService("GuiService")
local workspace = game:GetService("Workspace")
local localPlayer = players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")
pcall(
    function()
        --[[
          line: 16
          upvalues:
            playerGui (copy, index: 1)
        ]]
        playerGui.ScreenOrientation = Enum.ScreenOrientation.LandscapeSensor
    end
)
local parent = script.Parent
local shared = replicatedStorage:WaitForChild("Shared")
local Signal = require(shared:WaitForChild("Signal"))
local v15 = "Loc"
local child = require(shared:WaitForChild(v15))
child.Install()
local Theme = require(parent.Theme)
local UI = require(parent.UI)
v15 = require(parent.Sounds)
local Remotes = require(parent.Remotes)
local State = require(parent.State)
local MenuManager = require(parent.MenuManager)
local WeaponInfo = require(parent.WeaponInfo)
local WeaponIcon = require(parent.WeaponIcon)
local Portraits = require(parent.Portraits)
local Fighters = require(parent.Fighters)
WeaponIcon.Init(UI, WeaponInfo)
Portraits.Init(UI, Fighters)
pcall(
    function()
        --[[
          line: 44
          upvalues:
            guiService (copy, index: 1)
        ]]
        guiService.AutoSelectGuiEnabled = false
    end
)
UI.SelectionRing(playerGui)
local v26 = false
local v27 = v1

local function applyPlayerList()
    --[[
      name: applyPlayerList
      line: 60
      upvalues:
        v26 (ref,  index: 1)
        starterGui (copy, index: 2)
        State (copy, index: 3)
        v27 (ref,  index: 4)
    ]]
    if not v26 then
        return
    end

    pcall(
        function()
            --[[
              line: 66
              upvalues:
                starterGui (copy, index: 1)
                State (copy, index: 2)
                v27 (ref,  index: 3)
            ]]
            local playerList = Enum.CoreGuiType.PlayerList
            local enabled = not State.SeesMatch() and not v27()
            starterGui:SetCoreGuiEnabled(playerList, enabled)
        end
    )

    pcall(
        function()
            --[[
              line: 70
              upvalues:
                starterGui (copy, index: 1)
                State (copy, index: 2)
            ]]
            starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, not State.InMatch())
        end
    )
end

task.spawn(
    function()
        --[[
          line: 74
          upvalues:
            starterGui (copy, index: 1)
            State (copy, index: 2)
            v27 (ref,  index: 3)
            v26 (ref,  index: 4)
            applyPlayerList (copy, index: 5)
        ]]
        for _ = 1, 20 do
            if pcall(
                function()
                    --[[
                      line: 76
                      upvalues:
                        starterGui (copy, index: 1)
                        State (copy, index: 2)
                        v27 (ref,  index: 3)
                    ]]
                    starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
                    starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Health, false)
                    local playerList = Enum.CoreGuiType.PlayerList
                    local enabled = not State.SeesMatch() and not v27()
                    starterGui:SetCoreGuiEnabled(playerList, enabled)
                end
            ) then
                v26 = true
                applyPlayerList()

                return
            end

            task.wait(0.5)
        end
    end
)

local _, hud = UI.Screen("TR_HUD", 5, playerGui)
local _, v37 = UI.Screen("TR_Backdrop", 9, playerGui, {fullBleed = true})
UI.BackdropCanvas = v37
local _, menus = UI.Screen("TR_Menus", 10, playerGui)
local _, overlay = UI.Screen("TR_Overlay", 20, playerGui, {fullBleed = true})
local _, top = UI.Screen("TR_Top", 40, playerGui, {fullBleed = true})
local v44 = {
    HudHidden = false,
    UI = UI,
    Theme = Theme,
    Sounds = v15,
    Remotes = Remotes,
    State = State,
    MenuManager = MenuManager,
    WeaponInfo = WeaponInfo,
    WeaponIcon = WeaponIcon,
    Portraits = Portraits,
    Fighters = Fighters,
    Loc = child,
    Player = localPlayer,
    PlayerGui = playerGui,
    Canvas = {HUD = hud, Backdrop = v37, Menus = menus, Overlay = overlay, Top = top},
    HudHiddenChanged = Signal.new(),
    HeldWeaponChanged = Signal.new(),
    Debug = {},
    Toast = (function(a45, a46, a47)
        --[[
          name: Toast
          line: 119
        ]]
        print("[UI toast]", a45, a46)
    end)
}
local v48 = {}

function v44.SetHudHidden(key, a50)
    --[[
      name: SetHudHidden
      line: 126
      upvalues:
        v48 (copy, index: 1)
        v44 (copy, index: 2)
    ]]
    v48[key] = a50 and true or nil
    local hudHidden = next(v48) ~= nil

    if v44._refreshMenuOpen then
        task.defer(v44._refreshMenuOpen)
    end

    if hudHidden ~= v44.HudHidden then
        v44.HudHidden = hudHidden
        v44.HudHiddenChanged:Fire(hudHidden)
    end
end

function v44.IsHudHiddenFor(key)
    --[[
      name: IsHudHiddenFor
      line: 137
      upvalues:
        v48 (copy, index: 1)
    ]]
    return v48[key] == true
end

local contentProvider = game:GetService("ContentProvider")
local v54 = {}

function v44.PreloadThumb(key, a56)
    --[[
      name: PreloadThumb
      line: 145
      upvalues:
        v54 (copy, index: 1)
        contentProvider (copy, index: 2)
    ]]
    if type(key) ~= "string" or key == "" then
        return
    end

    if v54[key] ~= nil and not a56 then
        return
    end

    if v54[key] == nil then
        v54[key] = false
        pcall(
            function()
                --[[
                  line: 154
                  upvalues:
                    contentProvider (copy, index: 1)
                    key (copy, index: 2)
                ]]
                contentProvider:PreloadAsync({key})
            end
        )
        v54[key] = true

        return
    end

    local timestamp = os.clock()

    while v54[key] == false and os.clock() - timestamp < 8 do
        task.wait(0.1)
    end
end

State.MatchChanged:Connect(
    function(a58)
        --[[
          line: 165
          upvalues:
            v54 (copy, index: 1)
            v44 (copy, index: 2)
        ]]
        if a58 and type(a58.mapThumb) == "string" and v54[a58.mapThumb] == nil then
            task.spawn(v44.PreloadThumb, a58.mapThumb)
        end
    end
)

State.MatchEvent:Connect(
    function(a59, a60)
        --[[
          line: 170
          upvalues:
            v44 (copy, index: 1)
        ]]
        if a59 == "MatchStart" and type(a60) == "table" then
            task.spawn(v44.PreloadThumb, a60.mapThumb)
        end
    end
)

function v44.ProfileAction(a61, ...)
    --[[
      name: ProfileAction
      line: 178
      upvalues:
        State (copy, index: 1)
        v44 (copy, index: 2)
        Remotes (copy, index: 3)
    ]]
    if State.Mock then
        return v44.Debug._mockProfileAction(a61, ...)
    end

    local v62, v63, v64, v65 = Remotes.Invoke("ProfileAction", a61, ...)
    if not v62 then
        v44.Toast(tostring((v63 or "Server unavailable")), "error")
        return false, (tostring(v63))
    end

    if v63 ~= true then
        v44.Toast(tostring((v64 or "Couldn't do that")), "error")
        return false, v64
    end

    task.delay(0.6, State.Refresh)

    return true, nil, v65
end

function v44.QueueAction(a66, a67, a68, a69)
    --[[
      name: QueueAction
      line: 198
      upvalues:
        State (copy, index: 1)
        v44 (copy, index: 2)
        Remotes (copy, index: 3)
    ]]
    if State.Mock then
        if v44.Debug._mockQueueAction then
            return v44.Debug._mockQueueAction(a66, a69)
        end

        v44.Toast("(mock) " .. a66, "info")

        return true, nil
    end

    local v70, v71, v72 = Remotes.Invoke("QueueAction", a66, a67 or "menu", a68, a69)
    if not v70 then
        v44.Toast(tostring((v71 or "Server unavailable")), "error")
        return false, (tostring(v71))
    end

    if v71 == true then
        return true, nil
    end

    if v72 then
        v44.Toast(tostring(v72), "error")
    end

    return false, v72
end

State.Start()
require(parent.SettingsStore).Init(v44)
require(parent.Economy).Init(v44)
require(parent.Skins).Init(v44)
require(parent.Season).Init(v44)
require(parent.Wallet).Init(v44)
require(parent.QuestResults).Init(v44)
require(parent.Custom).Init(v44)
require(parent.Tribes).Init(v44)
MenuManager.Changed:Connect(
    function(a73)
        --[[
          line: 231
          upvalues:
            proximityPromptService (copy, index: 1)
        ]]
        proximityPromptService.Enabled = a73 == nil
    end
)
local v74 = false

local function refreshMenuOpen()
    --[[
      name: refreshMenuOpen
      line: 239
      upvalues:
        MenuManager (copy, index: 1)
        v48 (copy, index: 2)
        localPlayer (copy, index: 3)
        UI (copy, index: 4)
        v74 (ref,  index: 5)
        guiService (copy, index: 6)
    ]]
    local v76 = MenuManager.IsOpen()
        or v48.MatchEnd == true
        or v48.Intro == true
        or v48.Celebrate == true
        or v48.Reveal == true
        or v48.RankUp == true

    if localPlayer:GetAttribute("MenuOpen") ~= v76 then
        localPlayer:SetAttribute("MenuOpen", v76)
    end

    if UI.Touch then
        local v77 = v76 or localPlayer:GetAttribute("TouchControlsReady") == false
        v74 = v77
        pcall(
            function()
                --[[
                  line: 252
                  upvalues:
                    guiService (copy, index: 1)
                    v77 (copy, index: 2)
                ]]
                guiService.TouchControlsEnabled = not v77
            end
        )

        return
    end

    if UI.Gamepad and UI.TouchDevice then
        v74 = true
        pcall(
            function()
                --[[
                  line: 259
                  upvalues:
                    guiService (copy, index: 1)
                ]]
                guiService.TouchControlsEnabled = false
            end
        )

        return
    end

    if v74 then
        v74 = false
        pcall(
            function()
                --[[
                  line: 264
                  upvalues:
                    guiService (copy, index: 1)
                ]]
                guiService.TouchControlsEnabled = true
            end
        )
    end
end

MenuManager.Changed:Connect(refreshMenuOpen)

v27 = function()
    --[[
      line: 271
      upvalues:
        MenuManager (copy, index: 1)
        v44 (copy, index: 2)
    ]]
    return MenuManager.IsOpen() or v44.HudHidden == true
end

MenuManager.Changed:Connect(applyPlayerList)
v44.HudHiddenChanged:Connect(applyPlayerList)
UI.TouchChanged:Connect(refreshMenuOpen)
UI.GamepadChanged:Connect(refreshMenuOpen)
localPlayer:GetAttributeChangedSignal("TouchControlsReady"):Connect(refreshMenuOpen)
v44._refreshMenuOpen = refreshMenuOpen
task.defer(refreshMenuOpen)
v44.PendingEvent = nil

function v44.OnMatchEvent(a78)
    --[[
      name: OnMatchEvent
      line: 286
      upvalues:
        State (copy, index: 1)
        v44 (copy, index: 2)
    ]]
    State.MatchEvent:Connect(a78)

    if const pendingEvent = v44.PendingEvent then
        task.spawn(a78, pendingEvent.kind, pendingEvent.data)
    end
end

local v80 = {"Notifications", "LobbyHud", "MatchSettings", "RankedSwitch", "SeasonButton", "Hotbar", "ActionHints", "Nameplates", "TouchLayout", "Economy", "Party", "Joining", "DropReveal", "ChatTags", "CustomLobby", "Onboarding", "Moderation", "Overwatch", "CheaterBanned", "WalletHud"}
local v81 = {"MatchHud", "GunHud", "TabList", "KillFeed", "Decider", "Banners", "Celebration", "Spectate", "LoadoutSwap", "TeamChat"}
local v82 = {"Leaderboards", "CustomLive", "MoveDebug", "TribeHall", "News", "CrateNews", "SeasonStart", "RankSkins", "GoldenOffer"}
local v83 = {
    Mode = "ModeSelect",
    Ranks = "RankRoad",
    Loadout = "Loadout",
    Settings = "Settings",
    Collection = "Collection",
    Letter = "Letter",
    PlayerCard = "PlayerCard",
    CustomMatches = "CustomMatches",
    CustomHost = "CustomHost",
    Tribe = "Tribe",
    News = "News",
    CrateNews = "CrateNews",
    Trailer = "SeasonTrailer",
    GoldenOffer = "GoldenOffer",
    Shop = "Crates",
    Skins = "SkinLocker",
    Challenges = "Challenges",
    RankSkins = "RankSkins",
    SeasonStart = "SeasonStart",
    Season = "SeasonPass",
    Quests = "Quests",
    Wheel = "Wheel",
    Profile = "Profile",
    History = "MatchHistory",
    Report = "Report"
}
local screens = parent:WaitForChild("Screens")
local v85 = {}
local v86 = {}
local v87 = false

local function ensureScreen(childName)
    --[[
      name: ensureScreen
      line: 304
      upvalues:
        v86 (copy, index: 1)
        screens (copy, index: 2)
        v44 (copy, index: 3)
        v85 (copy, index: 4)
        v87 (ref,  index: 5)
        runService (copy, index: 6)
    ]]
    if v86[childName] then
        return true
    end

    v86[childName] = true
    local child = screens:FindFirstChild(childName) or screens:WaitForChild(childName, 5)
    if not child then
        warn("[UI] missing screen module " .. childName)
        return false
    end

    local timestamp = os.clock()
    local success, result = xpcall(
        function()
            --[[
              line: 315
              upvalues:
                child (copy, index: 1)
                v44 (copy, index: 2)
            ]]
            require(child).Init(v44)
        end,
        debug.traceback
    )
    local v94 = (os.clock() - timestamp) * 1000
    v85[childName] = v94

    if success then
        if v87 and runService:IsStudio() then
            print(string.format("[UI] built %s on demand in %.1f ms", childName, v94))
        end
    else
        warn("[UI] screen " .. childName .. " failed to init: " .. tostring(result))
    end

    return success
end

v44.EnsureScreen = ensureScreen

v44.IsScreenLoaded = function(key)
    --[[
      line: 328
      upvalues:
        v86 (copy, index: 1)
    ]]
    return v86[key] == true
end

MenuManager.SetLoader(
    function(key)
        --[[
          line: 332
          upvalues:
            v83 (copy, index: 1)
            ensureScreen (copy, index: 2)
        ]]
        if const childName = v83[key] then
            ensureScreen(childName)
        end
    end
)

v44.BuildMatchScreens = function()
    --[[
      name: buildMatchScreens
      line: 340
      upvalues:
        v81 (copy, index: 1)
        ensureScreen (copy, index: 2)
    ]]
    for _, childName in v81 do
        ensureScreen(childName)
    end
end

for _, childName in v80 do
    ensureScreen(childName)
end

local timestamp2 = os.clock()
v87 = true

State.PlayerStateChanged:Connect(
    function(a103)
        --[[
          line: 353
          upvalues:
            applyPlayerList (copy, index: 1)
            v81 (copy, index: 2)
            ensureScreen (copy, index: 3)
        ]]
        applyPlayerList()

        if a103 == "Match" then
            for _, childName in v81 do
                ensureScreen(childName)
            end
        end
    end
)

State.WatchChanged:Connect(
    function(a106)
        --[[
          line: 360
          upvalues:
            applyPlayerList (copy, index: 1)
            v81 (copy, index: 2)
            ensureScreen (copy, index: 3)
        ]]
        applyPlayerList()

        if a106 then
            for _, childName in v81 do
                ensureScreen(childName)
            end
        end
    end
)

if State.Watching() then
    for _, childName in v81 do
        ensureScreen(childName)
    end
end

applyPlayerList()

if State.InMatch() then
    for _, childName in v81 do
        ensureScreen(childName)
    end
end

State.MatchEvent:Connect(
    function(kind, data)
        --[[
          line: 375
          upvalues:
            v86 (copy, index: 1)
            Portraits (copy, index: 2)
            v44 (copy, index: 3)
            v81 (copy, index: 4)
            ensureScreen (copy, index: 5)
        ]]
        if kind == "MatchStart" and v86.MatchHud then
            Portraits.Reset()
        end

        local v115 = not v86.MatchHud
        local v116 = kind == "MatchEnd" and not v86.MatchEnd

        if not v115 and not v116 then
            return
        end

        v44.PendingEvent = {kind = kind, data = data}

        if kind == "MatchStart" then
            Portraits.Reset()
        end

        if v115 then
            for _, childName in v81 do
                ensureScreen(childName)
            end
        end

        if v116 then
            ensureScreen("MatchEnd")
        end

        v44.PendingEvent = nil
    end
)

local userInputService = game:GetService("UserInputService")
local Keybinds = require(replicatedStorage.Shared:WaitForChild("Keybinds"))
local InputMode = require(replicatedStorage.Shared:WaitForChild("InputMode"))

Keybinds.OnInput(
    "Began",
    function(a122, a123)
        --[[
          line: 403
          upvalues:
            userInputService (copy, index: 1)
            v44 (copy, index: 2)
            MenuManager (copy, index: 3)
        ]]
        if userInputService:GetFocusedTextBox() then
            return
        end

        if a122.KeyCode == Enum.KeyCode.M and not a123
            or a122.KeyCode == Enum.KeyCode.ButtonSelect and not v44.PadCapturing
        then
            MenuManager.Toggle("Settings")
        end
    end
)

local loadoutKeys = {kb = Enum.KeyCode.E, pad = Enum.KeyCode.ButtonX}
local timestamp3 = -math.huge
v44.LoadoutKeys = loadoutKeys
local v126 = {LoadoutPrompt = "Loadout", ContractPrompt = "Collection", LetterPrompt = "Letter", CustomMatchesPrompt = "CustomMatches", TribePrompt = "Tribe", TribeBoardPrompt = "Tribe"}
local v127 = {TribeBoardPrompt = "Leaderboard"}
local v128 = {Loadout = true, Collection = true, Letter = true, CustomMatches = true, Tribe = true}

MenuManager.Changed:Connect(
    function(key)
        --[[
          line: 430
          upvalues:
            v128 (copy, index: 1)
            timestamp3 (ref,  index: 2)
        ]]
        if key and v128[key] then
            timestamp3 = os.clock()
        end
    end
)

proximityPromptService.PromptTriggered:Connect(
    function(prompt: ProximityPrompt)
        --[[
          line: 435
          upvalues:
            v126 (copy, index: 1)
            loadoutKeys (copy, index: 2)
            MenuManager (copy, index: 3)
            v127 (copy, index: 4)
            timestamp3 (ref,  index: 5)
        ]]
        if const v131 = v126[prompt.Name] then
            loadoutKeys.kb = prompt.KeyboardKeyCode
            loadoutKeys.pad = prompt.GamepadKeyCode
            MenuManager.Open(v131, v127[prompt.Name])
            timestamp3 = os.clock()
        end
    end
)

userInputService.InputBegan:Connect(
    function(input: InputObject)
        --[[
          line: 444
          upvalues:
            MenuManager (copy, index: 1)
            v128 (copy, index: 2)
            userInputService (copy, index: 3)
            loadoutKeys (copy, index: 4)
            timestamp3 (ref,  index: 5)
        ]]
        local v133 = MenuManager.Current()

        if not v133 or not v128[v133] or userInputService:GetFocusedTextBox() then
            return
        end

        if input.KeyCode ~= loadoutKeys.kb and input.KeyCode ~= loadoutKeys.pad then
            return
        end

        if os.clock() - timestamp3 < 0.3 then
            return
        end

        MenuManager.Close(v133)
    end
)

task.spawn(
    function()
        --[[
          line: 458
          upvalues:
            localPlayer (copy, index: 1)
            v82 (copy, index: 2)
            ensureScreen (copy, index: 3)
        ]]
        if not localPlayer.Character then
            localPlayer.CharacterAdded:Wait()
        end

        task.wait(1)

        for _, childName in v82 do
            ensureScreen(childName)
        end
    end
)

if runService:IsStudio() then
    local debug = v44.Debug

    debug.open = function(a137, ...)
        --[[
          line: 471
          upvalues:
            MenuManager (copy, index: 1)
        ]]
        MenuManager.Open(a137, ...)
        return true
    end

    debug.close = function()
        --[[
          line: 475
          upvalues:
            MenuManager (copy, index: 1)
        ]]
        MenuManager.CloseAll()
        return true
    end

    debug.notify = function(a138, a139)
        --[[
          line: 479
          upvalues:
            v44 (copy, index: 1)
        ]]
        v44.Toast(a138, a139)
        return true
    end

    debug.skinFxShow = function(a140)
        --[[
          line: 487
          upvalues:
            v44 (copy, index: 1)
        ]]
        local SkinFxShowcase = require(script.Parent:WaitForChild("SkinFxShowcase"))

        if a140 ~= false and a140 ~= nil then
            return SkinFxShowcase.Open(v44, a140)
        end

        SkinFxShowcase.Close()

        return "closed"
    end

    debug.skinFx = function(skin, a143)
        --[[
          line: 495
          upvalues:
            shared (copy, index: 1)
            localPlayer (copy, index: 2)
            workspace (copy, index: 3)
        ]]
        local childName = "SkinFx"
        local child = require(shared:WaitForChild(childName))

        if not child.Has(skin) then
            local parts = {}

            for v147 in child.DEFS do
                table.insert(parts, v147)
            end

            table.sort(parts)

            return "no kill effect for " .. tostring(skin) .. " (have: " .. table.concat(parts, ", ") .. ")"
        end

        local parent
        local position
        local character = localPlayer.Character
        local position2 = if const humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart") then humanoidRootPart.Position else workspace.CurrentCamera.CFrame.Position
        local magnitude = 80
        position, parent = nil, nil

        for _, descendant in workspace:GetDescendants() do
            if descendant:IsA("Humanoid") then
                if not descendant.Parent then
                    continue
                end

                if descendant.Parent == character then
                    continue
                end

                if not descendant.Parent:IsA("Model") then
                    continue
                end

                local humanoidRootPart2 = descendant.Parent:FindFirstChild("HumanoidRootPart")

                if not humanoidRootPart2
                    or not humanoidRootPart2:IsA("BasePart")
                    or not ((humanoidRootPart2.Position - position2).Magnitude < magnitude)
                then
                    continue
                end

                local parent2 = descendant.Parent
                magnitude = (humanoidRootPart2.Position - position2).Magnitude
                position = humanoidRootPart2.Position
                parent = parent2
            end
        end

        local position3 = position or position2
        local play = child.Play
        local v160 = {position = position3, victim = parent or character, killer = character}
        local own = a143 ~= false
        v160.own = own
        play(skin, v160)
        local v162 = {skin = skin, on = if parent then parent.Name else "self"}
        v162.at = string.format("%.1f, %.1f, %.1f", position3.X, position3.Y, position3.Z)
        return v162
    end

    debug.event = function(a163, a164)
        --[[
          line: 521
          upvalues:
            State (copy, index: 1)
        ]]
        State.InjectEvent(a163, a164)
        return true
    end

    debug.snapshot = function(a165)
        --[[
          line: 525
          upvalues:
            State (copy, index: 1)
        ]]
        State.InjectSnapshot(a165)
        return true
    end

    debug.attr = function(a166, a167)
        --[[
          line: 529
          upvalues:
            State (copy, index: 1)
        ]]
        State.SetMockAttr(a166, a167)
        return true
    end

    debug.profile = function(a168, ...)
        --[[
          line: 535
          upvalues:
            State (copy, index: 1)
            debug (copy, index: 2)
        ]]
        if type(a168) == "table" then
            State.SetProfile(a168, true)
            return true
        elseif const profileScreen = debug.profileScreen then
            return (profileScreen(a168, ...))
        end

        return "Profile screen not built"
    end

    debug.setting = function(a170, a171)
        --[[
          line: 544
        ]]
        local SettingsStore = require(script.Parent:WaitForChild("SettingsStore"))
        SettingsStore.Set(a170, a171, true)

        return SettingsStore.Get(a170)
    end

    debug.screens = function()
        --[[
          line: 549
          upvalues:
            v86 (copy, index: 1)
        ]]
        local parts = {}

        for v174 in v86 do
            table.insert(parts, v174)
        end

        table.sort(parts)

        return table.concat(parts, ",")
    end

    debug.loc = function(a175)
        --[[
          line: 559
          upvalues:
            child (copy, index: 1)
            playerGui (copy, index: 2)
        ]]
        local parts = {"lang " .. child.Lang()}

        if a175 ~= "clip" then
            for _, v178 in child.Missing(playerGui) do
                table.insert(parts, v178[1] .. " | " .. v178[2])
            end

            return table.concat(parts, "\n")
        end

        for _, descendant in playerGui:GetDescendants() do
            if not descendant:IsA("TextLabel") and not descendant:IsA("TextButton") then
                continue
            end

            if descendant.Visible then
                if descendant.Text ~= "" and not descendant.TextFits then
                    table.insert(parts, descendant:GetFullName() .. " | " .. descendant.Text)
                end
            end
        end

        return table.concat(parts, "\n")
    end

    debug.instances = function()
        --[[
          line: 574
          upvalues:
            playerGui (copy, index: 1)
        ]]
        local count = 0

        for _, v183 in playerGui:GetDescendants() do
            count += 1
        end

        return count
    end

    debug.device = function(a184, x: number, y: number)
        --[[
          line: 582
          upvalues:
            workspace (copy, index: 1)
            UI (copy, index: 2)
        ]]
        local v187
        local camera = workspace.CurrentCamera
        local v189 = camera and camera.ViewportSize or Vector2.new(1920, 1080)

        if type(x) ~= "number" or type(y) ~= "number" then
            v187 = v189
        else
            v187 = Vector2.new(x, y)
        end

        if a184 == "desktop1080" then
            local v190 = math.min(v187.X / 1920, v187.Y / 1080)
            local rect = Vector2.new(math.floor(v190 * 1920), (math.floor(v190 * 1080)))
            UI.SetDebugDevice({compact = false, topInset = 48.333333333333336, rect = rect, scale = rect.X / 1600, topLeft = v187 ~= v189}, false)

            return {rect = rect}
        end

        local v192 = ({iphone14 = {bar = 44, safe = Vector2.new(750, 390), full = Vector2.new(844, 390)}, iphone13promax = {bar = 44, safe = Vector2.new(832, 407), full = Vector2.new(926, 428)}, galaxya06 = {bar = 40, safe = Vector2.new(705, 338), full = Vector2.new(800, 360)}, ipad = {bar = 44, tablet = true, safe = Vector2.new(1180, 800), full = Vector2.new(1180, 820)}})[a184
            or ""]
        if not v192 then
            UI.SetDebugDevice(nil)
            return "reset"
        end

        local v193 = math.min(v192.full.X / 1280, v192.full.Y / 600)
        local v194 = math.min(v187.X / v192.safe.X, v187.Y / v192.safe.Y)
        local rect = Vector2.new(math.floor(v192.safe.X * v194), (math.floor(v192.safe.Y * v194)))
        UI.SetDebugDevice({rect = rect, scale = v193 * v194, topLeft = v187 ~= v189, tablet = v192.tablet, topInset = v192.bar / v193}, true)

        return {rect = rect, canvas = rect / (v193 * v194)}
    end

    debug.screen = function(a196, a197, a198)
        --[[
          line: 613
          upvalues:
            UI (copy, index: 1)
            workspace (copy, index: 2)
            Theme (copy, index: 3)
        ]]
        if type(a196) ~= "number" or type(a197) ~= "number" then
            UI.SetDebugDevice(nil)
            return "reset"
        end

        local v199
        local camera = workspace.CurrentCamera
        local v201 = camera and camera.ViewportSize or Vector2.new(1920, 1080)
        local v202 = math.min(v201.X / a196, v201.Y / a197)
        local rect = Vector2.new(math.floor(a196 * v202), (math.floor(a197 * v202)))

        if a198 ~= true then
            v199 = math.min(a196 / 1600, a197 / 900)
        else
            v199 = math.clamp(math.min(a196 / Theme.DesignSize.X, a197 / Theme.DesignSize.Y), 0.4, 1.6)
        end

        UI.SetDebugDevice({topLeft = false, rect = rect, scale = v199 * v202, compact = a197 < 560, topInset = 58 / v199}, false)

        return {rect = rect, canvas = rect / (v199 * v202)}
    end

    debug.chat = function()
        --[[
          line: 629
          upvalues:
            UI (copy, index: 1)
            v44 (copy, index: 2)
        ]]
        local v204 = UI.ChatRect()
        local v205 = v44.LobbyColumn and v44.LobbyColumn.Shift() or Vector2.zero
        local v206 = {rect = if v204 then string.format("%d,%d %d,%d", v204.Min.X, v204.Min.Y, v204.Max.X, v204.Max.Y) else "closed"}
        v206.shift = string.format("%d,%d", v205.X, v205.Y)
        return v206
    end

    debug.gamepad = function(a207, a208)
        --[[
          line: 639
          upvalues:
            UI (copy, index: 1)
            MenuManager (copy, index: 2)
            guiService (copy, index: 3)
        ]]
        if a207 ~= "tv" then
            if a207 == true or a207 == false then
                UI.SetDebugGamepad(a207)
            elseif a207 ~= "auto" then
                if a207 == "hud" then
                    return MenuManager.HudFocus(a208)
                end

                if a207 == "back" then
                    return MenuManager.Back()
                end
            else
                UI.SetDebugGamepad(nil)
            end
        else
            UI.SetDebugTenFoot(a208 == true)
        end

        local selectedObject = guiService.SelectedObject
        local v210 = {gamepad = UI.Gamepad, tv = UI.TenFoot, selected = if selectedObject then selectedObject:GetFullName() else false}
        v210.menu = MenuManager.Current() or false
        v210.hudFocus = MenuManager.HudFocused()
        v210.screenFocus = MenuManager.HasFocus()
        v210.padBlocked = MenuManager.PadBlocked()
        return v210
    end

    debug.input = function(a211, a212)
        --[[
          line: 667
          upvalues:
            InputMode (copy, index: 1)
            UI (copy, index: 2)
            guiService (copy, index: 3)
        ]]
        if a211 ~= "phone" then
            if a211 == "gamepad" or a211 == "touch" or a211 == "keyboard" then
                InputMode.SetDebug(a211)
            elseif a211 == "auto" then
                InputMode.SetDebug(nil)
            end
        else
            local setDebugTouchDevice = InputMode.SetDebugTouchDevice
            local v214 = if a212 ~= nil then a212 == true and true or false else nil
            setDebugTouchDevice(v214)
        end

        task.wait(0.45)
        local v215 = InputMode.Debug()
        v215.uiTouch, v215.uiGamepad, v215.uiTouchDevice, v215.compact = UI.Touch, UI.Gamepad, UI.TouchDevice, UI.Compact
        local success, touchControlsEnabled = pcall(
            function()
                --[[
                  line: 678
                  upvalues:
                    guiService (copy, index: 1)
                ]]
                return guiService.TouchControlsEnabled
            end
        )
        v215.robloxTouchControls = success and touchControlsEnabled

        return v215
    end

    debug.padInput = function(stick: string, a219, a220)
        --[[
          line: 693
          upvalues:
            Keybinds (copy, index: 1)
        ]]
        local success, result = pcall(
            function()
                --[[
                  line: 694
                  upvalues:
                    stick (copy, index: 1)
                ]]
                return Enum.KeyCode[stick]
            end
        )

        if not success or not result then
            return "unknown KeyCode " .. tostring(stick)
        end

        local function fire(a224, userInputState, position)
            --[[
              name: fire
              line: 700
              upvalues:
                result (copy, index: 1)
                Keybinds (copy, index: 2)
            ]]
            Keybinds.FakeInput:Fire(a224, {Delta = Vector3.new(0, 0, 0), KeyCode = result, UserInputType = Enum.UserInputType.Gamepad1, UserInputState = userInputState, Position = position}, false)
        end

        if string.sub(stick, 1, 10) == "Thumbstick" then
            local number = tonumber(a219) or 0
            local number2 = tonumber(a220) or 0
            local change = Enum.UserInputState.Change
            local position = Vector3.new(number, number2, 0)
            Keybinds.FakeInput:Fire("Changed", {Delta = Vector3.new(0, 0, 0), KeyCode = result, UserInputType = Enum.UserInputType.Gamepad1, UserInputState = change, Position = position}, false)

            if number == 0 and number2 == 0 then
                local endValue = Enum.UserInputState.End
                Keybinds.FakeInput:Fire("Ended", {Position = Vector3.new(0, 0, 0), Delta = Vector3.new(0, 0, 0), KeyCode = result, UserInputType = Enum.UserInputType.Gamepad1, UserInputState = endValue}, false)
            end

            return {stick = stick, x = number, y = number2}
        end

        if a219 == "down" then
            local begin = Enum.UserInputState.Begin
            Keybinds.FakeInput:Fire("Began", {Position = Vector3.new(0, 0, 0), Delta = Vector3.new(0, 0, 0), KeyCode = result, UserInputType = Enum.UserInputType.Gamepad1, UserInputState = begin}, false)
        elseif a219 == "up" then
            local endValue = Enum.UserInputState.End
            local v234 = {Position = Vector3.new(0, 0, 0), Delta = Vector3.new(0, 0, 0), KeyCode = result, UserInputType = Enum.UserInputType.Gamepad1, UserInputState = endValue}
            Keybinds.FakeInput:Fire("Ended", v234, false)
        else
            local v235 = Enum.UserInputState.Begin
            local v236 = {Position = Vector3.new(0, 0, 0), Delta = Vector3.new(0, 0, 0), KeyCode = result, UserInputType = Enum.UserInputType.Gamepad1, UserInputState = v235}
            Keybinds.FakeInput:Fire("Began", v236, false)
            v235 = task.wait
            local v237 = a219 ~= "hold" and 0.05 or tonumber(a220) or 0.8
            v235(v237)
            local endValue = Enum.UserInputState.End
            local v239 = {Position = Vector3.new(0, 0, 0), Delta = Vector3.new(0, 0, 0), KeyCode = result, UserInputType = Enum.UserInputType.Gamepad1, UserInputState = endValue}
            Keybinds.FakeInput:Fire("Ended", v239, false)
        end

        return true
    end

    debug.padBind = function(a240, a241, a242)
        --[[
          line: 729
          upvalues:
            Keybinds (copy, index: 1)
        ]]
        local SettingsStore = require(script.Parent:WaitForChild("SettingsStore"))

        if a240 == "reset" then
            local changed = Keybinds.PadResetAll()
            SettingsStore.SavePadBinds(changed)

            return {changed = changed}
        end

        if a241 == "-" then
            Keybinds.PadClear(a240, a242 or 1)
            SettingsStore.SavePadBinds({a240})

            return {changed = {a240}, now = Keybinds.PadGet(a240)}
        end

        local changed, v246 = Keybinds.PadAssign(a240, a242 or 1, a241 or "")

        if 0 < #changed then
            SettingsStore.SavePadBinds(changed)
        end

        local moved = {}

        for _, v249 in v246 do
            moved[v249.id] = table.concat(v249.now, ",")
        end

        return {changed = changed, moved = moved, now = Keybinds.PadGet(a240)}
    end

    debug.padState = function()
        --[[
          line: 751
          upvalues:
            Keybinds (copy, index: 1)
            MenuManager (copy, index: 2)
            v44 (copy, index: 3)
            localPlayer (copy, index: 4)
            State (copy, index: 5)
            debug (copy, index: 6)
        ]]
        local success
        local unsaved
        local v252 = {}
        local binds = {}

        for _, padAction in Keybinds.PAD_ACTIONS do
            binds[padAction.id] = table.concat(Keybinds.PadGet(padAction.id), ",")
        end

        v252.binds = binds
        v252.allDefault = Keybinds.PadAllDefault()
        v252.padBlocked = Keybinds.PadBlocked()
        v252.menuPadBlocked = MenuManager.PadBlocked()
        local padCapturing = v44.PadCapturing == true
        v252.padCapturing = padCapturing
        local ias = {}
        local tribesInputs = localPlayer:FindFirstChild("TribesInputs")

        for _, childName in {"Jump", "Slide"} do
            local child2 = tribesInputs and tribesInputs:FindFirstChild(childName)
            local parts = {}

            if child2 then
                for _, child in child2:GetChildren() do
                    if child:IsA("InputBinding") and child.Name ~= "Script" then
                        table.insert(parts, child.Name .. "=" .. child.KeyCode.Name)
                    end
                end

                table.sort(parts)
            end

            ias[childName] = table.concat(parts, " ")
        end

        v252.ias = ias
        local cas = {}
        local contextActionService = game:GetService("ContextActionService")

        for _, actionName in {"TribesFirstPerson", "TribesShoulderSwap", "TribesSpectateCycle", "TribesFreeCursor"} do
            local boundActionInfo = contextActionService:GetBoundActionInfo(actionName)
            local parts = {}

            if type(boundActionInfo) == "table" and type(boundActionInfo.inputTypes) == "table" then
                for _, inputType in boundActionInfo.inputTypes do
                    table.insert(parts, (tostring(inputType.Name)))
                end
            end

            cas[actionName] = if 0 < #parts then table.concat(parts, ",") else false
        end

        v252.cas = cas
        local profileGp = {}
        local profile = State.Profile

        if type(profile) == "table" and type(profile.settings) == "table" then
            for text, setting in profile.settings do
                if type(text) == "string" then
                    local substring = string.sub(text, 1, 3)

                    if substring ~= Keybinds.PAD_PREFIX then
                        continue
                    end

                    profileGp[text] = setting
                end
            end
        end

        v252.profileGp = profileGp
        local success2, result = pcall(require, script.Parent:WaitForChild("SettingsStore"))

        if success2 then
            unsaved = result.PendingKeys()
        else
            unsaved = false
        end

        v252.unsaved = unsaved

        if debug.padSettings then
            local v280
            local result2
            success, result2 = pcall(debug.padSettings)

            if success then
                v280 = result2
            else
                v280 = tostring(result2)
            end

            v252.settings = v280
        end

        return v252
    end

    debug.padCaps = function(pattern: string)
        --[[
          line: 809
          upvalues:
            playerGui (copy, index: 1)
            UI (copy, index: 2)
        ]]
        local v283 = {}

        for _, descendant in playerGui:GetDescendants() do
            if descendant:IsA("Frame") then
                local visible

                if descendant.Name ~= "KeyCap"
                    and descendant.Name ~= "PadPrev"
                    and descendant.Name ~= "PadNext"
                then
                    continue
                end

                local v287 = UI.CapInfo(descendant)
                if not v287 then
                    continue
                end

                if not v287.pad then
                    continue
                end

                local fullName = descendant:GetFullName()
                local text = string.gsub(fullName, "^.-PlayerGui%.", "")

                if pattern and not string.find(text, pattern, 1, true) then
                    continue
                end

                local visible2 = v287.visible
                local parent = descendant.Parent
                visible = visible2

                while visible and parent do
                    if parent:IsA("LayerCollector") then
                        break
                    end

                    if not parent:IsA("GuiObject") or parent.Visible then
                        parent = parent.Parent
                    else
                        visible = false
                        parent = parent.Parent
                    end
                end

                local stringFormat = string.format
                local pad = v287.pad
                local v294 = v287.padUnbound and " (unbound)" or ""
                local v295 = visible and " shown" or ""
                v283[text] = stringFormat("%s%s%s", pad, v294, v295)
            end
        end

        return v283
    end

    debug.platform = function()
        --[[
          line: 833
          upvalues:
            UI (copy, index: 1)
            InputMode (copy, index: 2)
        ]]
        local v296 = UI.CanvasSize()
        return {touch = UI.Touch, gamepad = UI.Gamepad, touchDevice = UI.TouchDevice, input = InputMode.Get(), tv = UI.TenFoot, compact = UI.Compact, tablet = UI.Tablet, scale = math.floor((UI.Scale * 1000) + 0.5) / 1000, canvas = string.format("%dx%d", v296.X, v296.Y), topInset = UI.TopInset()}
    end

    local v297 = {
        killfeed = "KillFeed",
        banner = "Banners",
        matchEnd = "MatchEnd",
        finalRound = "Decider",
        loadoutSwap = "LoadoutSwap",
        ranks = "RankRoad",
        rankUp = "RankUp",
        playerCard = "PlayerCard",
        shop = "Crates",
        crate = "Crates",
        crateOpen = "CrateOpen",
        skinLocker = "SkinLocker",
        skinFxPreview = "SkinLocker",
        modeSelect = "ModeSelect",
        challenges = "Challenges",
        settingsOpen = "Settings",
        rankSkins = "RankSkins",
        seasonPass = "SeasonPass",
        profile = "Profile",
        history = "MatchHistory",
        customMatches = "CustomMatches"
    }

    local function onInvoke(key, ...)
        --[[
          name: onInvoke
          line: 849
          upvalues:
            v297 (copy, index: 1)
            ensureScreen (copy, index: 2)
            debug (copy, index: 3)
        ]]
        if v297[key] then
            ensureScreen(v297[key])
        end

        local v300 = debug[key]
        if not v300 then
            return "unknown command " .. tostring(key)
        end

        local success, result = pcall(v300, ...)
        if not success then
            return "error: " .. tostring(result)
        end

        if result == nil then
            return true
        end

        return result
    end

    local function makeHook()
        --[[
          name: makeHook
          line: 860
          upvalues:
            onInvoke (copy, index: 1)
            playerGui (copy, index: 2)
        ]]
        local trDebug = Instance.new("BindableFunction")
        trDebug.Name = "TR_Debug"
        trDebug.OnInvoke = onInvoke
        trDebug.Parent = playerGui
    end

    local trDebug = Instance.new("BindableFunction")
    trDebug.Name = "TR_Debug"
    trDebug.OnInvoke = onInvoke
    trDebug.Parent = playerGui

    playerGui.ChildRemoved:Connect(
        function(child: Instance)
            --[[
              line: 867
              upvalues:
                playerGui (copy, index: 1)
                onInvoke (copy, index: 2)
            ]]
            if child.Name == "TR_Debug" then
                task.defer(
                    function()
                        --[[
                          line: 869
                          upvalues:
                            playerGui (copy, index: 1)
                            onInvoke (copy, index: 2)
                        ]]
                        if not playerGui:FindFirstChild("TR_Debug") then
                            local trDebug = Instance.new("BindableFunction")
                            trDebug.Name = "TR_Debug"
                            trDebug.OnInvoke = onInvoke
                            trDebug.Parent = playerGui
                        end
                    end
                )
            end
        end
    )

    local success, result = pcall(
        function()
            --[[
              line: 877
              upvalues:
                parent (copy, index: 1)
                v44 (copy, index: 2)
            ]]
            require(parent.Mock).Init(v44)
        end
    )
    if not success then
        warn("[UI] mock init failed: " .. tostring(result))
    end
end

task.spawn(
    function()
        --[[
          line: 887
          upvalues:
            parent (copy, index: 1)
            v81 (copy, index: 2)
            ensureScreen (copy, index: 3)
            v44 (copy, index: 4)
            hud (copy, index: 5)
        ]]
        local replay = parent.Parent:WaitForChild("Replay", 30)
        local hudBridge = replay and replay:WaitForChild("HudBridge", 10)

        if not hudBridge or not hudBridge:IsA("ModuleScript") then
            return
        end

        local success, result = pcall(require, hudBridge)

        if not success or type(result) ~= "table" then
            return
        end

        local v314 = {}
        result.ui = {
            Enter = (function(a315)
                --[[
                  name: Enter
                  line: 899
                  upvalues:
                    v81 (copy, index: 1)
                    ensureScreen (copy, index: 2)
                    v44 (copy, index: 3)
                    hud (copy, index: 4)
                    v314 (copy, index: 5)
                ]]
                for _, childName in v81 do
                    ensureScreen(childName)
                end

                local hotbarRoot = v44.HotbarRoot
                local root = v44.MatchHud and v44.MatchHud.Root

                for _, child in hud:GetChildren() do
                    if child:IsA("GuiObject") then
                        if not child.Visible then
                            continue
                        end

                        if child ~= hotbarRoot and child ~= root then
                            child.Visible = false
                            table.insert(v314, child)
                        end
                    end
                end

                if v44.Hotbar and v44.Hotbar.SetReplaySource then
                    v44.Hotbar.SetReplaySource(a315)
                end

                if v44.MatchHud and v44.MatchHud.SetReplaySource then
                    v44.MatchHud.SetReplaySource(a315.model)
                end
            end),
            Leave = (function()
                --[[
                  name: Leave
                  line: 916
                  upvalues:
                    v44 (copy, index: 1)
                    v314 (copy, index: 2)
                ]]
                if v44.Hotbar and v44.Hotbar.SetReplaySource then
                    v44.Hotbar.SetReplaySource(nil)
                end

                if v44.MatchHud and v44.MatchHud.SetReplaySource then
                    v44.MatchHud.SetReplaySource(nil)
                end

                for _, v323 in v314 do
                    if v323.Parent then
                        v323.Visible = true
                    end
                end

                table.clear(v314)
            end)
        }
    end
)

localPlayer:SetAttribute("UIReady", true)
local parts = {}

for v325, v326 in v85 do
    table.insert(parts, string.format("%s=%.1f", v325, v326))
end

table.sort(parts)
local uiStartup = string.format("total=%.1fms | %s", (timestamp2 - timestamp) * 1000, table.concat(parts, " "))
localPlayer:SetAttribute("UIStartup", uiStartup)

if runService:IsStudio() then
    print("[UI] startup " .. uiStartup)
end