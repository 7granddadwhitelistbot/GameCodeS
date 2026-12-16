local setSnow
local step
local v3

do
    local function localTime(a5)
        --[[
          name: localTime
          line: 752
        ]]
        local success, result = pcall(
            function()
                --[[
                  line: 753
                  upvalues:
                    a5 (copy, index: 1)
                ]]
                return DateTime.fromUnixTimestamp(a5):FormatLocalTime("dddd h:mm A", "en-us")
            end
        )
        if success then
            return string.upper(result) .. " YOUR TIME"
        end

        return ""
    end
end

local lighting = game:GetService("Lighting")
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local tweenService = game:GetService("TweenService")
local userInputService = game:GetService("UserInputService")
local workspace = game:GetService("Workspace")
local Config = require(replicatedStorage.Shared.Config)
require(replicatedStorage.Shared:WaitForChild("Loc")).Install()
local UIAssets = require(replicatedStorage.Shared.UIAssets)
local Theme = require(script.Parent.Parent.UI.Theme)
local updateCountdown2 = Config.UPDATE_COUNTDOWN
if not updateCountdown2 then
    return
end

do
    local function emblem(a20)
        --[[
          name: emblem
          line: 44
          upvalues:
            UIAssets (copy, index: 1)
        ]]
        local ranks = UIAssets.Ranks
        return ranks and ranks[string.lower(a20.name)] or a20.img or ""
    end
end

local Sfx = nil
pcall(
    function()
        --[[
          line: 49
          upvalues:
            Sfx (ref,  index: 1)
            replicatedStorage (copy, index: 2)
        ]]
        Sfx = require(replicatedStorage.Shared.Sfx)
    end
)
local colors = Theme.Colors
local color3FromRGB = Color3.fromRGB
local v25 = updateCountdown2.skyHours * 3600
local v26 = updateCountdown2.goldenHours * 3600
local color3 = color3FromRGB(168, 222, 255)
local imageColor3 = color3FromRGB(12, 16, 30)
local imageColor32 = color3FromRGB(34, 82, 158)
local fontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy)
local fontFace2 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.ExtraBold)
local localPlayer = players.LocalPlayer
local camera = workspace.CurrentCamera

do
    local timestamp = os.clock()

    while localPlayer:GetAttribute("LoadingShownMs") == nil and os.clock() - timestamp < 30 do
        task.wait(0.2)
    end
end

do
    local function shipped()
        --[[
          name: shipped
          line: 89
          upvalues:
            workspace (copy, index: 1)
            updateCountdown2 (copy, index: 2)
            replicatedStorage (copy, index: 3)
        ]]
        if workspace:GetAttribute("CountdownPreviewShipped") == true then
            return true
        end

        return updateCountdown2.shipped ~= nil
            and replicatedStorage.Shared:FindFirstChild(updateCountdown2.shipped) ~= nil
    end
end

if updateCountdown2.shipped
    and replicatedStorage.Shared:FindFirstChild(updateCountdown2.shipped)
    and workspace:GetAttribute("CountdownPreview") == nil
    and workspace:GetAttribute("CountdownPreviewAt") == nil
then
    return
end

do
    local function inLobby()
        --[[
          name: inLobby
          line: 104
          upvalues:
            localPlayer (copy, index: 1)
        ]]
        return localPlayer:GetAttribute("State") ~= "Match"
    end
end

do
    local function now()
        --[[
          name: now
          line: 109
          upvalues:
            workspace (copy, index: 1)
            updateCountdown2 (copy, index: 2)
        ]]
        local serverTimeNow = workspace:GetServerTimeNow()
        local countdownPreview = workspace:GetAttribute("CountdownPreview")
        local countdownPreviewAt = workspace:GetAttribute("CountdownPreviewAt")

        if type(countdownPreview) == "number" and type(countdownPreviewAt) == "number" then
            return updateCountdown2.at - countdownPreview + (serverTimeNow - countdownPreviewAt)
        end

        return serverTimeNow
    end
end

do
    local function play(a42)
        --[[
          name: play
          line: 118
          upvalues:
            Sfx (ref, index: 1)
        ]]
        if Sfx then
            pcall(Sfx.PlayUI, a42)
        end
    end
end

local updateCountdownSky = Instance.new("Part")
updateCountdownSky.Name = "UpdateCountdownSky"
updateCountdownSky.Anchored = true
updateCountdownSky.CanCollide = false
updateCountdownSky.CanQuery = false
updateCountdownSky.CanTouch = false
updateCountdownSky.CastShadow = false
updateCountdownSky.Transparency = 1
updateCountdownSky.Size = Vector3.new(357, 64, 0.20000000298023224)
updateCountdownSky.CFrame = CFrame.lookAt(Vector3.new(0, 66, -135), Vector3.new(0, 9, 120))
updateCountdownSky.Parent = workspace

local updateCountdown = Instance.new("SurfaceGui")
updateCountdown.Name = "UpdateCountdown"
updateCountdown.Adornee = updateCountdownSky
updateCountdown.Face = Enum.NormalId.Front
updateCountdown.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
updateCountdown.PixelsPerStud = 3.361344537815126
updateCountdown.LightInfluence = 0
updateCountdown.Brightness = 1.25
updateCountdown.MaxDistance = 2000
updateCountdown.ResetOnSpawn = false
updateCountdown.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local root = Instance.new("Frame")
root.Name = "Root"
root.BackgroundTransparency = 1
root.Size = UDim2.fromScale(1, 1)
root.Parent = updateCountdown

local function text(name: string, a48: number, a49: number, a50: number, a51: number, fontFace, a53: number, frame: Frame?)
    --[[
      name: text
      line: 159
      upvalues:
        root (copy, index: 1)
        imageColor3 (copy, index: 2)
        colors (copy, index: 3)
    ]]
    local frame2 = Instance.new("Frame")
    frame2.Name = name
    frame2.BackgroundTransparency = 1
    frame2.AnchorPoint = Vector2.new(0.5, 0.5)
    frame2.Position = UDim2.fromOffset(a48, a49)
    frame2.Size = UDim2.fromOffset(a50, a51)
    frame2.Parent = frame or root

    local scale = Instance.new("UIScale")
    scale.Parent = frame2

    local function mk(name: string, a59: number, textColor3, textTransparency: number, zIndex: number)
        --[[
          name: mk
          line: 169
          upvalues:
            fontFace (copy, index: 1)
            frame2 (copy, index: 2)
        ]]
        local textLabel = Instance.new("TextLabel")
        textLabel.Name = name
        textLabel.BackgroundTransparency = 1
        textLabel.TextScaled = true
        textLabel.FontFace = fontFace
        textLabel.TextColor3 = textColor3
        textLabel.TextTransparency = textTransparency
        textLabel.Position = UDim2.fromOffset(0, a59)
        textLabel.Size = UDim2.fromScale(1, 1)
        textLabel.Text = ""
        textLabel.ZIndex = zIndex
        textLabel.Parent = frame2
        return textLabel
    end

    local shadow = mk("Shadow", a53, imageColor3, 0.45, 1)
    local label = mk("Text", 0, colors.White, 0, 2)

    return {label = label, shadow = shadow, holder = frame2, scale = scale}
end

do
    local plate = Instance.new("ImageLabel")
    plate.Name = "Plate"
    plate.BackgroundTransparency = 1
    plate.Image = "rbxassetid://90962482350826"
    plate.ImageColor3 = imageColor32
    plate.ImageTransparency = 0.08
    plate.ScaleType = Enum.ScaleType.Stretch
    plate.AnchorPoint = Vector2.new(0.5, 0.5)
    plate.Position = UDim2.fromOffset(600, 112)
    plate.Size = UDim2.fromOffset(1240, 300)
    plate.Parent = root
end

local v67 = text("Title", 600, 82, 1000, 84, fontFace, 4)
v67.label.Text = updateCountdown2.title
v67.shadow.Text = updateCountdown2.title
local v68 = text("Timer", 600, 168, 480, 74, fontFace, 4)
local v69 = text("When", 600, 22, 600, 24, fontFace2, 2)
local updateCountdownSkyBig = updateCountdownSky:Clone()
updateCountdownSkyBig.Name = "UpdateCountdownSkyBig"
updateCountdownSkyBig.CFrame = updateCountdownSky.CFrame * CFrame.new(0, 0, -0.3)
updateCountdownSkyBig.Parent = workspace

local updateCountdownBig = updateCountdown:Clone()
updateCountdownBig.Name = "UpdateCountdownBig"
updateCountdownBig.Adornee = updateCountdownSkyBig
updateCountdownBig.PixelsPerStud = 1.680672268907563
updateCountdownBig:ClearAllChildren()
local root2 = Instance.new("Frame")
root2.Name = "Root"
root2.BackgroundTransparency = 1
root2.Size = UDim2.fromScale(1, 1)
root2.Parent = updateCountdownBig
local v73 = text("Big", 300, 62, 560, 84, fontFace, 4, root2)
v73.holder.Visible = false
local v74 = {v67, v68, v69}
local v75 = {}

do
    local ceilingValue = math.ceil(#updateCountdown2.ranks / 2)

    for v77, rank in updateCountdown2.ranks do
        do
            local v79 = if v77 <= ceilingValue then 310 - (ceilingValue - v77) * 74 else 890 + ((v77 - ceilingValue) - 1) * 74
            local rank2, img

            do
                local v82
                local v83 = false

                do
                    local frame = Instance.new("Frame")
                    frame.Name = rank.name
                    frame.BackgroundTransparency = 1
                    frame.AnchorPoint = Vector2.new(0.5, 0.5)
                    frame.Position = UDim2.fromOffset(v79, 168)
                    frame.Size = UDim2.fromOffset(62, 62)
                    frame.Parent = root

                    local emblem = Instance.new("ImageLabel")
                    emblem.Name = "Emblem"
                    emblem.BackgroundTransparency = 1

                    if const ranks = UIAssets.Ranks then
                        rank2 = ranks[string.lower(rank.name)]

                        if rank2 then
                            v82 = rank2
                        else
                            v83 = true
                        end
                    else
                        v83 = true
                    end

                    if v83 then
                        img = rank.img

                        if img then
                            v82 = img
                        else
                            v82 = ""
                        end
                    end

                    emblem.Image = v82
                    emblem.ScaleType = Enum.ScaleType.Fit
                    emblem.Size = UDim2.fromScale(1, 1)
                    emblem.Parent = frame

                    do
                        local scale = Instance.new("UIScale")
                        scale.Parent = frame
                        table.insert(v75, {cell = frame, img = emblem, scale = scale})
                    end
                end
            end
        end
    end
end

local hero = Instance.new("Frame")
hero.Name = "Hero"
hero.BackgroundTransparency = 1
hero.AnchorPoint = Vector2.new(0.5, 0.5)
hero.Position = UDim2.fromOffset(640, 120)
hero.Size = UDim2.fromOffset(620, 210)
hero.Visible = false
hero.ZIndex = 3
hero.Parent = root

local instance = Instance.new("UIScale")
instance.Parent = hero

local glow = Instance.new("ImageLabel")
glow.Name = "Glow"
glow.BackgroundTransparency = 1
glow.Image = "rbxassetid://90962482350826"
glow.ImageTransparency = 1
glow.ScaleType = Enum.ScaleType.Stretch
glow.AnchorPoint = Vector2.new(0.5, 0.5)
glow.Position = UDim2.fromOffset(100, 105)
glow.Size = UDim2.fromOffset(300, 300)
glow.Parent = hero

local instance2 = Instance.new("UIScale")
instance2.Parent = glow

local emblem = Instance.new("ImageLabel")
emblem.Name = "Emblem"
emblem.BackgroundTransparency = 1
emblem.ScaleType = Enum.ScaleType.Fit
emblem.AnchorPoint = Vector2.new(0.5, 0.5)
emblem.Position = UDim2.fromOffset(100, 105)
emblem.Size = UDim2.fromOffset(180, 180)
emblem.ZIndex = 4
emblem.Parent = hero
local v93 = text("Kicker", 370, 66, 320, 30, fontFace2, 2, hero)
local v94 = text("HeroName", 370, 124, 320, 80, fontFace, 4, hero)

for _, v96 in {v93, v94} do
    do
        local v97 = v96
        v97.label.TextXAlignment = Enum.TextXAlignment.Left
        v97.shadow.TextXAlignment = Enum.TextXAlignment.Left
        v97.label.ZIndex = 5
        v97.shadow.ZIndex = 4
    end
end

v93.label.Text = "NEW RANK REVEALED"
v93.shadow.Text = "NEW RANK REVEALED"
v93.label.TextColor3 = color3
local flyer = Instance.new("ImageLabel")
flyer.Name = "Flyer"
flyer.BackgroundTransparency = 1
flyer.ScaleType = Enum.ScaleType.Fit
flyer.AnchorPoint = Vector2.new(0.5, 0.5)
flyer.Visible = false
flyer.ZIndex = 6
flyer.Parent = root
updateCountdown.Parent = localPlayer:WaitForChild("PlayerGui")
updateCountdownBig.Parent = localPlayer:WaitForChild("PlayerGui")
local updateCountdownBanner = Instance.new("ScreenGui")
updateCountdownBanner.Name = "UpdateCountdownBanner"
updateCountdownBanner.ResetOnSpawn = false
updateCountdownBanner.DisplayOrder = 30
updateCountdownBanner.IgnoreGuiInset = false
updateCountdownBanner.Parent = localPlayer:WaitForChild("PlayerGui")

local banner = Instance.new("Frame")
banner.Name = "Banner"
banner.AnchorPoint = Vector2.new(0.5, 1)
banner.Position = UDim2.new(0.5, 0, 0, -10)
banner.Size = UDim2.fromOffset(420, 92)
banner.BackgroundColor3 = color3FromRGB(14, 17, 24)
banner.BackgroundTransparency = 0.08
banner.Visible = false
banner.Parent = updateCountdownBanner

do
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0, 14)
    uiCorner.Parent = banner
end

do
    local uiStroke = Instance.new("UIStroke")
    uiStroke.Thickness = 2
    uiStroke.Color = color3
    uiStroke.Transparency = 0.25
    uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    uiStroke.Parent = banner
end

local imageLabel = Instance.new("ImageLabel")
imageLabel.BackgroundTransparency = 1
imageLabel.ScaleType = Enum.ScaleType.Fit
imageLabel.Position = UDim2.fromOffset(12, 10)
imageLabel.Size = UDim2.fromOffset(72, 72)
imageLabel.Parent = banner

do
    local textLabel = Instance.new("TextLabel")
    textLabel.BackgroundTransparency = 1
    textLabel.Position = UDim2.fromOffset(98, 14)
    textLabel.Size = UDim2.new(1, -110, 0, 22)
    textLabel.FontFace = fontFace2
    textLabel.TextSize = 17
    textLabel.TextColor3 = color3
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    textLabel.Text = "NEW RANK REVEALED"
    textLabel.Parent = banner
end

local textLabel = Instance.new("TextLabel")
textLabel.BackgroundTransparency = 1
textLabel.Position = UDim2.fromOffset(98, 38)
textLabel.Size = UDim2.new(1, -110, 0, 40)
textLabel.FontFace = fontFace
textLabel.TextScaled = true
textLabel.TextColor3 = colors.White
textLabel.TextXAlignment = Enum.TextXAlignment.Left
textLabel.Parent = banner
local count = 0

local function showBanner(rank)
    --[[
      name: showBanner
      line: 372
      upvalues:
        count (ref,  index: 1)
        imageLabel (copy, index: 2)
        UIAssets (copy, index: 3)
        textLabel (copy, index: 4)
        banner (copy, index: 5)
        tweenService (copy, index: 6)
    ]]
    count += 1
    local v109 = count
    local ranks = UIAssets.Ranks
    imageLabel.Image = ranks and ranks[string.lower(rank.name)] or rank.img or ""
    textLabel.Text = rank.name
    banner.Position = UDim2.new(0.5, 0, 0, -10)
    banner.Visible = true
    local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    local propertyTable = {Position = UDim2.new(0.5, 0, 0, 110)}
    tweenService:Create(banner, tweenInfo, propertyTable):Play()

    task.delay(
        4.2,
        function()
            --[[
              line: 380
              upvalues:
                count (ref,  index: 1)
                v109 (copy, index: 2)
                tweenService (copy, index: 3)
                banner (copy, index: 4)
            ]]
            if count == v109 then
                local tween = tweenService:Create(banner, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(0.5, 0, 0, -10)})

                tween.Completed:Once(
                    function()
                        --[[
                          line: 383
                          upvalues:
                            count (ref,  index: 1)
                            v109 (copy, index: 2)
                            banner (copy, index: 3)
                        ]]
                        if count == v109 then
                            banner.Visible = false
                        end
                    end
                )

                tween:Play()
            end
        end
    )
end

local updateCountdownFx = Instance.new("Folder")
updateCountdownFx.Name = "UpdateCountdownFx"
updateCountdownFx.Parent = workspace
local random = Random.new()
local rightVector = updateCountdownSky.CFrame.RightVector
local upVector = updateCountdownSky.CFrame.UpVector
local vector3 = -updateCountdownSky.CFrame.LookVector

do
    local function around(a120, a121, a122)
        --[[
          name: around
          line: 405
          upvalues:
            rightVector (copy, index: 1)
            upVector (copy, index: 2)
            vector3 (copy, index: 3)
        ]]
        return (Vector3.new(0, 66, -135) + (rightVector * a120)) + (upVector * a121) + (vector3 * (a122 or 30))
    end
end

local v123 = {}

local function fwSound(key: string, a126: number, a127: number, volume: number)
    --[[
      name: fwSound
      line: 414
      upvalues:
        Sfx (ref,  index: 1)
        v123 (copy, index: 2)
        random (copy, index: 3)
    ]]
    if not Sfx or os.clock() - (v123[key] or 0) < a126 then
        return
    end

    v123[key] = os.clock()
    task.delay(
        a127,
        function()
            --[[
              line: 419
              upvalues:
                Sfx (ref,  index: 1)
                key (copy, index: 2)
                volume (copy, index: 3)
                random (copy, index: 4)
            ]]
            pcall(Sfx.Play, key, nil, {volume = volume, pitch = random:NextNumber(0.94, 1.06)})
        end
    )
end

do
    local function boom(a130)
        --[[
          name: boom
          line: 423
          upvalues:
            fwSound (copy, index: 1)
        ]]
        fwSound("Firework/Explode", 0.25, 0.15, 1)
        fwSound("Firework/Crackle", 0.6, 0.45, 1)
    end
end

local function burst(a132, startValue, a134)
    --[[
      name: burst
      line: 428
      upvalues:
        updateCountdownFx (copy, index: 1)
        colors (copy, index: 2)
    ]]
    local parent = Instance.new("Part")
    parent.Anchored = true
    parent.CanCollide = false
    parent.CanQuery = false
    parent.CanTouch = false
    parent.Transparency = 1
    parent.Size = Vector3.new(1, 1, 1)
    parent.CFrame = CFrame.new(a132)
    parent.Parent = updateCountdownFx

    local function emitter(particleCount: number, a138, a139, a140: number, interpolatedValue, brightness: number)
        --[[
          name: emitter
          line: 438
          upvalues:
            startValue (copy, index: 1)
            parent (copy, index: 2)
        ]]
        local particleEmitter = Instance.new("ParticleEmitter")
        particleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        particleEmitter.LightEmission = 1
        particleEmitter.LightInfluence = 0
        particleEmitter.Brightness = brightness
        particleEmitter.Color = ColorSequence.new(interpolatedValue, startValue)
        particleEmitter.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, a138), NumberSequenceKeypoint.new(0.7, a138 * 0.6), NumberSequenceKeypoint.new(1, 0)})
        particleEmitter.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.75, 0.15), NumberSequenceKeypoint.new(1, 1)})
        particleEmitter.Lifetime = NumberRange.new(a140 * 0.75, a140)
        particleEmitter.Speed = NumberRange.new(a139 * 0.8, a139)
        particleEmitter.SpreadAngle = Vector2.new(180, 180)
        particleEmitter.Acceleration = Vector3.new(0, -22, 0)
        particleEmitter.Drag = 1.6
        particleEmitter.Rate = 0
        particleEmitter.RotSpeed = NumberRange.new(-180, 180)
        particleEmitter.Parent = parent
        particleEmitter:Emit(particleCount)
    end

    emitter(math.floor(a134 * 120), a134 * 8, a134 * 72, 2, startValue:Lerp(colors.White, 0.1), 3)
    emitter(math.floor(a134 * 26), a134 * 4, a134 * 36, 2.6, startValue:Lerp(colors.White, 0.6), 2)
    task.delay(
        4,
        function()
            --[[
              line: 460
              upvalues:
                parent (copy, index: 1)
            ]]
            parent:Destroy()
        end
    )
end

local function rocket(a145, startValue, a147)
    --[[
      name: rocket
      line: 466
      upvalues:
        random (copy, index: 1)
        colors (copy, index: 2)
        updateCountdownFx (copy, index: 3)
        tweenService (copy, index: 4)
        burst (copy, index: 5)
        fwSound (copy, index: 6)
    ]]
    local vector3 = Vector3.new(a145.X + random:NextNumber(-20, 20), 30, a145.Z + random:NextNumber(-10, 10))
    local instance = Instance.new("Part")
    instance.Anchored = true
    instance.CanCollide = false
    instance.CanQuery = false
    instance.CanTouch = false
    instance.CastShadow = false
    instance.Material = Enum.Material.Neon
    instance.Color = startValue:Lerp(colors.White, 0.5)
    instance.Size = Vector3.new(1.600000023841858, 1.600000023841858, 1.600000023841858)
    instance.Shape = Enum.PartType.Ball
    instance.CFrame = CFrame.new(vector3)

    local attachment0 = Instance.new("Attachment")
    attachment0.Position = Vector3.new(0, 0.800000011920929, 0)
    attachment0.Parent = instance

    local attachment1 = Instance.new("Attachment")
    attachment1.Position = Vector3.new(0, -0.800000011920929, 0)
    attachment1.Parent = instance

    local trail = Instance.new("Trail")
    trail.Attachment0 = attachment0
    trail.Attachment1 = attachment1
    trail.Lifetime = 0.45
    trail.LightEmission = 1
    trail.FaceCamera = true
    trail.Color = ColorSequence.new(startValue:Lerp(colors.White, 0.6), startValue)
    trail.Transparency = NumberSequence.new(0, 1)
    trail.WidthScale = NumberSequence.new(1, 0)
    trail.Parent = instance
    instance.Parent = updateCountdownFx
    local tween = tweenService:Create(instance, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {CFrame = CFrame.new(a145)})

    tween.Completed:Once(
        function()
            --[[
              line: 497
              upvalues:
                instance (copy, index: 1)
                burst (copy, index: 2)
                a145 (copy, index: 3)
                startValue (copy, index: 4)
                a147 (copy, index: 5)
                fwSound (copy, index: 6)
            ]]
            instance.Transparency = 1
            burst(a145, startValue, a147)
            fwSound("Firework/Explode", 0.25, 0.15, 1)
            fwSound("Firework/Crackle", 0.6, 0.45, 1)
            task.delay(
                0.6,
                function()
                    --[[
                      line: 501
                      upvalues:
                        instance (copy, index: 1)
                    ]]
                    instance:Destroy()
                end
            )
        end
    )

    tween:Play()
end

local v154 = {color3FromRGB(168, 222, 255), color3FromRGB(236, 244, 255), color3FromRGB(86, 160, 255), color3FromRGB(186, 150, 255), color3FromRGB(120, 236, 214), color3FromRGB(255, 170, 220)}

local function volley(a156, a157: number, a158, a159)
    --[[
      name: volley
      line: 511
      upvalues:
        random (copy, index: 1)
        localPlayer (copy, index: 2)
        rocket (copy, index: 3)
        rightVector (copy, index: 4)
        upVector (copy, index: 5)
        vector3 (copy, index: 6)
        v154 (copy, index: 7)
    ]]
    for index = 1, a156 do
        task.delay(
            (((index - 1) / math.max(1, a156 - 1)) * a157) + random:NextNumber(0, 0.15),
            function()
                --[[
                  line: 513
                  upvalues:
                    localPlayer (copy, index: 1)
                    index (copy, index: 2)
                    random (copy, index: 3)
                    rocket (copy, index: 4)
                    rightVector (copy, index: 5)
                    upVector (copy, index: 6)
                    vector3 (copy, index: 7)
                    a158 (copy, index: 8)
                    v154 (copy, index: 9)
                    a159 (copy, index: 10)
                ]]
                if localPlayer:GetAttribute("State") == "Match" then
                    return
                end

                local v161 = index % 2 ~= 0 and -1 or 1
                local v162 = v161 * random:NextNumber(150, 260)
                local v163 = random:NextNumber(10, 80)

                if index % 3 == 0 then
                    v162 = random:NextNumber(-140, 140)
                    v163 = random:NextNumber(70, 110)
                end

                rocket(((Vector3.new(0, 66, -135) + (rightVector * v162)) + (upVector * v163)) + (vector3 * 30), (a158
                    or v154[random:NextInteger(1, #v154)]), a159)
            end
        )
    end
end

local lighting2 = replicatedStorage:FindFirstChild("Lighting")
local lobby = lighting2 and lighting2:FindFirstChild("Lobby")
local LobbyTheme = require(replicatedStorage.Shared:WaitForChild("LobbyTheme"))

do
    local function base(attributeName: string, a169)
        --[[
          name: base
          line: 536
          upvalues:
            lobby (copy, index: 1)
            LobbyTheme (copy, index: 2)
        ]]
        local v170 = lobby and lobby:GetAttribute(attributeName)
        local lightingValue = LobbyTheme.LightingValue
        local v172 = if v170 ~= nil then v170 else a169

        return lightingValue(attributeName, v172)
    end
end

local atmosphere = lobby and lobby:FindFirstChildOfClass("Atmosphere")

do
    local function atmBase(key, a176)
        --[[
          name: atmBase
          line: 541
          upvalues:
            LobbyTheme (copy, index: 1)
            atmosphere (copy, index: 2)
        ]]
        local effectValue = LobbyTheme.EffectValue
        local v178 = if atmosphere then atmosphere[key] else a176

        return effectValue("Atmosphere", key, v178)
    end
end

local v179 = {}
local clockTime = lobby and lobby:GetAttribute("ClockTime")

do
    local lightingValue = LobbyTheme.LightingValue
    local v182 = clockTime == nil and 16.3 or clockTime
    v179.clock = lightingValue("ClockTime", v182)
end

local color32 = color3FromRGB(214, 184, 140)
local colorShiftTop = lobby and lobby:GetAttribute("ColorShift_Top")
local lightingValue = LobbyTheme.LightingValue
local v186 = if colorShiftTop ~= nil then colorShiftTop else color32
v179.shiftTop = lightingValue("ColorShift_Top", v186)
local brightness = lobby and lobby:GetAttribute("Brightness")

do
    local lightingValue2 = LobbyTheme.LightingValue
    local v189 = brightness == nil and 2.5 or brightness
    v179.brightness = lightingValue2("Brightness", v189)
end

local color33 = color3FromRGB(136, 128, 126)
local outdoorAmbient = lobby and lobby:GetAttribute("OutdoorAmbient")
local lightingValue3 = LobbyTheme.LightingValue
local v193 = if outdoorAmbient ~= nil then outdoorAmbient else color33
v179.outdoor = lightingValue3("OutdoorAmbient", v193)
local color34 = color3FromRGB(224, 210, 190)
local effectValue = LobbyTheme.EffectValue
local v196 = if atmosphere then atmosphere.Color else color34
v179.atmColor = effectValue("Atmosphere", "Color", v196)
local color35 = color3FromRGB(170, 160, 178)

do
    local effectValue2 = LobbyTheme.EffectValue
    local v199 = if atmosphere then atmosphere.Decay else color35
    v179.atmDecay = effectValue2("Atmosphere", "Decay", v199)
end

local effectValue3 = LobbyTheme.EffectValue
local v201 = not atmosphere and 1.2 or atmosphere.Haze
v179.atmHaze = effectValue3("Atmosphere", "Haze", v201)
effectValue3 = LobbyTheme.EffectValue
local v202 = not atmosphere and 0.24 or atmosphere.Density
v179.atmDensity = effectValue3("Atmosphere", "Density", v202)
effectValue3 = LobbyTheme.EffectValue
local v203 = not atmosphere and 0.08 or atmosphere.Glare
v179.atmGlare = effectValue3("Atmosphere", "Glare", v203)
local sunRaysEffect = lobby and lobby:FindFirstChildOfClass("SunRaysEffect")
local effectValue4 = LobbyTheme.EffectValue
local v206 = not sunRaysEffect and 0.035 or sunRaysEffect.Intensity
v179.rays = effectValue4("SunRaysEffect", "Intensity", v206)
local v207 = {clock = 16.6, haze = 1.45, density = 0.27, glare = 0.05, bright = 2.35, rays = 0.03, shiftTop = color3FromRGB(206, 212, 226), atmColor = color3FromRGB(198, 214, 232), atmDecay = color3FromRGB(148, 166, 198), outdoor = color3FromRGB(126, 138, 162)}
local v208 = {clock = 17.35, haze = 1.75, density = 0.3, glare = 0.3, bright = 2.15, rays = 0.05, shiftTop = color3FromRGB(172, 194, 240), atmColor = color3FromRGB(174, 198, 240), atmDecay = color3FromRGB(108, 128, 200), outdoor = color3FromRGB(118, 134, 180)}
local updateCountdownGrade = Instance.new("ColorCorrectionEffect")
updateCountdownGrade.Name = "UpdateCountdownGrade"
updateCountdownGrade.Enabled = false
updateCountdownGrade.Parent = camera
local LightingController = nil
pcall(
    function()
        --[[
          line: 571
          upvalues:
            LightingController (ref, index: 1)
        ]]
        LightingController = require(script.Parent.Parent.Core.LightingController)
    end
)

do
    local function lobbyLit()
        --[[
          name: lobbyLit
          line: 574
          upvalues:
            LightingController (ref, index: 1)
        ]]
        if not LightingController then
            return true
        end

        local success, result = pcall(LightingController.Current)

        return success and (result == "Lobby")
    end
end

local v214 = {w = 0, d = 0}
local v215 = false

local function paintSky(alpha, alpha2)
    --[[
      name: paintSky
      line: 584
      upvalues:
        localPlayer (copy, index: 1)
        LightingController (ref,  index: 2)
        updateCountdownGrade (copy, index: 3)
        v215 (ref,  index: 4)
        lighting (copy, index: 5)
        v179 (copy, index: 6)
        v207 (copy, index: 7)
        v208 (copy, index: 8)
        colors (copy, index: 9)
        color3FromRGB (copy, index: 10)
    ]]
    if localPlayer:GetAttribute("State") ~= "Match" then
        local v219

        if LightingController then
            local success, result = pcall(LightingController.Current)
            v219 = success
            v219 = v219 and result == "Lobby"
        else
            v219 = true
        end

        if v219 then
            local clockTime
            local colorShiftTop
            local brightness2
            local v225
            local tintColor

            if alpha <= 0.001 then
                if alpha2 <= 0.001 then
                    if v215 then
                        lighting.ClockTime = v179.clock
                        lighting.ColorShift_Top = v179.shiftTop
                        lighting.Brightness = v179.brightness
                        lighting.OutdoorAmbient = v179.outdoor

                        if const atmosphere = lighting:FindFirstChildOfClass("Atmosphere") then
                            atmosphere.Color, atmosphere.Decay, atmosphere.Haze, atmosphere.Density, atmosphere.Glare = v179.atmColor, v179.atmDecay, v179.atmHaze, v179.atmDensity, v179.atmGlare
                        end

                        if const sunRaysEffect = lighting:FindFirstChildOfClass("SunRaysEffect") then
                            sunRaysEffect.Intensity = v179.rays
                        end

                        v215 = false
                    end

                    updateCountdownGrade.Enabled = false

                    return
                end
            end

            v215 = true

            local function mix(startValue, targetValue, targetValue2)
                --[[
                  name: mix
                  line: 611
                  upvalues:
                    alpha (copy, index: 1)
                    alpha2 (copy, index: 2)
                ]]
                if typeof(startValue) ~= "Color3" then
                    local v233 = startValue + (targetValue - startValue) * alpha
                    return v233 + ((targetValue2 - v233) * alpha2)
                end

                local startValue2 = startValue:Lerp(targetValue, alpha)

                return startValue2:Lerp(targetValue2, alpha2)
            end

            local clock = v179.clock
            local clock2 = v207.clock
            local clock3 = v208.clock

            if typeof(clock) ~= "Color3" then
                local v238 = clock + (clock2 - clock) * alpha
                clockTime = v238 + (clock3 - v238) * alpha2
            else
                clockTime = clock:Lerp(clock2, alpha):Lerp(clock3, alpha2)
            end

            lighting.ClockTime = clockTime
            local shiftTop = v179.shiftTop
            local shiftTop2 = v207.shiftTop
            local shiftTop3 = v208.shiftTop

            if typeof(shiftTop) ~= "Color3" then
                local v242 = shiftTop + (shiftTop2 - shiftTop) * alpha
                colorShiftTop = v242 + (shiftTop3 - v242) * alpha2
                colorShiftTop = v179
            else
                colorShiftTop = shiftTop:Lerp(shiftTop2, alpha):Lerp(shiftTop3, alpha2)
                colorShiftTop = v179
            end

            lighting.ColorShift_Top = colorShiftTop
            local brightness = colorShiftTop.brightness
            local bright = v207.bright
            local bright2 = v208.bright

            if typeof(brightness) ~= "Color3" then
                local v246 = brightness + (bright - brightness) * alpha
                brightness2 = v246 + (bright2 - v246) * alpha2
            else
                brightness2 = brightness:Lerp(bright, alpha):Lerp(bright2, alpha2)
            end

            lighting.Brightness = brightness2
            local outdoor = colorShiftTop.outdoor
            local outdoor2 = v207.outdoor
            local outdoor3 = v208.outdoor

            if typeof(outdoor) ~= "Color3" then
                local v250 = outdoor + (outdoor2 - outdoor) * alpha
                v225 = v250 + (outdoor3 - v250) * alpha2
                v225 = lighting
            else
                v225 = outdoor:Lerp(outdoor2, alpha):Lerp(outdoor3, alpha2)
                v225 = lighting
            end

            lighting.OutdoorAmbient = v225

            if const sunRaysEffect = v225:FindFirstChildOfClass("SunRaysEffect") then
                local intensity
                local rays = colorShiftTop.rays
                local rays2 = v207.rays
                local rays3 = v208.rays

                if typeof(rays) ~= "Color3" then
                    local v256 = rays + (rays2 - rays) * alpha
                    intensity = v256 + (rays3 - v256) * alpha2
                else
                    intensity = rays:Lerp(rays2, alpha):Lerp(rays3, alpha2)
                end

                sunRaysEffect.Intensity = intensity
            end

            if const atmosphere = lighting:FindFirstChildOfClass("Atmosphere") then
                local color
                local decay
                local haze3
                local density3
                local glare3
                local atmColor = colorShiftTop.atmColor
                local atmColor2 = v207.atmColor
                local atmColor3 = v208.atmColor

                if typeof(atmColor) ~= "Color3" then
                    local v266 = atmColor + (atmColor2 - atmColor) * alpha
                    color = v266 + (atmColor3 - v266) * alpha2
                else
                    color = atmColor:Lerp(atmColor2, alpha):Lerp(atmColor3, alpha2)
                end

                atmosphere.Color = color
                local atmDecay = colorShiftTop.atmDecay
                local atmDecay2 = v207.atmDecay
                local atmDecay3 = v208.atmDecay

                if typeof(atmDecay) ~= "Color3" then
                    local v270 = atmDecay + (atmDecay2 - atmDecay) * alpha
                    decay = v270 + (atmDecay3 - v270) * alpha2
                    decay = v179
                else
                    decay = atmDecay:Lerp(atmDecay2, alpha):Lerp(atmDecay3, alpha2)
                    decay = v179
                end

                atmosphere.Decay = decay
                local atmHaze = decay.atmHaze
                local haze = v207.haze
                local haze2 = v208.haze

                if typeof(atmHaze) ~= "Color3" then
                    local v274 = atmHaze + (haze - atmHaze) * alpha
                    haze3 = v274 + (haze2 - v274) * alpha2
                else
                    haze3 = atmHaze:Lerp(haze, alpha):Lerp(haze2, alpha2)
                end

                atmosphere.Haze = haze3
                local atmDensity = decay.atmDensity
                local density = v207.density
                local density2 = v208.density

                if typeof(atmDensity) ~= "Color3" then
                    local v278 = atmDensity + (density - atmDensity) * alpha
                    density3 = v278 + (density2 - v278) * alpha2
                    density3 = v179
                else
                    density3 = atmDensity:Lerp(density, alpha):Lerp(density2, alpha2)
                    density3 = v179
                end

                atmosphere.Density = density3
                local atmGlare = density3.atmGlare
                local glare = v207.glare
                local glare2 = v208.glare

                if typeof(atmGlare) ~= "Color3" then
                    local v282 = atmGlare + (glare - atmGlare) * alpha
                    glare3 = v282 + (glare2 - v282) * alpha2
                else
                    glare3 = atmGlare:Lerp(glare, alpha):Lerp(glare2, alpha2)
                end

                atmosphere.Glare = glare3
            end

            updateCountdownGrade.Enabled = true
            local white = colors.White
            local targetValue = color3FromRGB(238, 245, 255)
            local targetValue2 = color3FromRGB(226, 238, 255)

            if typeof(white) ~= "Color3" then
                local v286 = white + (targetValue - white) * alpha
                tintColor = v286 + (targetValue2 - v286) * alpha2
            else
                tintColor = white:Lerp(targetValue, alpha):Lerp(targetValue2, alpha2)
            end

            updateCountdownGrade.TintColor = tintColor
            updateCountdownGrade.Saturation = alpha * -0.04
            updateCountdownGrade.Contrast = alpha * 0.06
            updateCountdownGrade.Brightness = 0

            return
        end
    end

    updateCountdownGrade.Enabled = false
    v215 = false
end

local countdownSnow = Instance.new("Part")
countdownSnow.Name = "CountdownSnow"
countdownSnow.Anchored = true
countdownSnow.CanCollide = false
countdownSnow.CanQuery = false
countdownSnow.CanTouch = false
countdownSnow.CastShadow = false
countdownSnow.Transparency = 1
countdownSnow.Size = Vector3.new(150, 1, 150)

local snow = Instance.new("ParticleEmitter")
snow.Name = "Snow"
snow.Texture = "rbxasset://textures/particles/smoke_main.dds"
snow.Color = ColorSequence.new(color3FromRGB(226, 232, 240))
snow.LightEmission = 0
snow.LightInfluence = 1
snow.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.08, 0.2), NumberSequenceKeypoint.new(0.88, 0.3), NumberSequenceKeypoint.new(1, 1)})
snow.Size = NumberSequence.new(0.3)
snow.Lifetime = NumberRange.new(8, 10)
snow.Speed = NumberRange.new(5, 7)
snow.SpreadAngle = Vector2.new(16, 16)
snow.EmissionDirection = Enum.NormalId.Bottom
snow.Acceleration = Vector3.new(1, 0, 0.5)
snow.Drag = 0.2
snow.RotSpeed = NumberRange.new(-50, 50)
snow.Rotation = NumberRange.new(0, 360)
snow.Shape = Enum.ParticleEmitterShape.Box
snow.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
snow.Enabled = false
snow.Parent = countdownSnow
local v289 = userInputService.TouchEnabled and not userInputService.KeyboardEnabled and 30 or 48

do
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams.IgnoreWater = true

    local function underRoof(position2: Vector3)
        --[[
          name: underRoof
          line: 684
          upvalues:
            players (copy, index: 1)
            raycastParams (copy, index: 2)
            workspace (copy, index: 3)
        ]]
        local filterDescendantsInstances = {}

        if const character = players.LocalPlayer.Character then
            table.insert(filterDescendantsInstances, character)
        end

        local position = position2

        for _ = 1, 4 do
            raycastParams.FilterDescendantsInstances = filterDescendantsInstances
            local raycastResult = workspace:Raycast(position, Vector3.new(0, (position2.Y + 60) - position.Y, 0), raycastParams)
            if not raycastResult then
                return false
            end

            if not raycastResult.Instance:IsA("BasePart") or not (0.9 < raycastResult.Instance.Transparency) then
                return true
            end

            table.insert(filterDescendantsInstances, raycastResult.Instance)
            position = raycastResult.Position
        end

        return false
    end

    local v298 = 0
    local timestamp = 0

    setSnow = function(snow2)
        --[[
          name: setSnow
          line: 707
          upvalues:
            v298 (ref,  index: 1)
            timestamp (ref,  index: 2)
            workspace (copy, index: 3)
            localPlayer (copy, index: 4)
            LightingController (ref,  index: 5)
            underRoof (copy, index: 6)
            countdownSnow (copy, index: 7)
            snow (copy, index: 8)
            v289 (copy, index: 9)
            players (copy, index: 10)
        ]]
        v298 = snow2
        local timestamp2 = os.clock()

        if timestamp2 - timestamp < 0.4 then
            return
        end

        timestamp = timestamp2
        local camera = workspace.CurrentCamera
        local v303 = false

        if 0 < snow2 then
            v303 = false

            if camera ~= nil then
                v303 = localPlayer:GetAttribute("State") ~= "Match"

                if v303 then
                    if LightingController then
                        local success, result = pcall(LightingController.Current)
                        v303 = success
                        v303 = v303 and result == "Lobby"
                    else
                        v303 = true
                    end

                    v303 = v303 and not underRoof(camera.CFrame.Position)
                end
            end
        end

        if v303 then
            countdownSnow.Parent = camera
            snow.Rate = math.floor((v289 * snow2) + 0.5)
        end

        if snow.Enabled ~= v303 then
            snow.Enabled = v303

            if not v303 and players.LocalPlayer:GetAttribute("State") == "Match" then
                snow:Clear()
            end
        end
    end
end

runService.RenderStepped:Connect(
    function()
        --[[
          line: 727
          upvalues:
            snow (copy, index: 1)
            workspace (copy, index: 2)
            countdownSnow (copy, index: 3)
        ]]
        if not snow.Enabled then
            return
        elseif const camera = workspace.CurrentCamera then
            local position = camera.CFrame.Position
            local lookVector = camera.CFrame.LookVector
            local vector3 = Vector3.new(lookVector.X, 0, lookVector.Z) * 20
            countdownSnow.CFrame = CFrame.new(position.X + vector3.X, position.Y + 38, position.Z + vector3.Z)
        end
    end
)

local function clock(ceilingValue: number)
    --[[
      name: clock
      line: 741
    ]]
    local v312 = ceilingValue // 86400
    local v313 = ceilingValue // 3600 % 24
    local v314 = ceilingValue // 60 % 60
    local v315 = ceilingValue % 60

    if 0 < v312 then
        return string.format("%dD %02d:%02d:%02d", v312, v313, v314, v315)
    end

    if 0 < v313 then
        return string.format("%d:%02d:%02d", v313, v314, v315)
    end

    return string.format("%d:%02d", v314, v315)
end

local at = updateCountdown2.at

do
    local success, result = pcall(
        function()
            --[[
              line: 753
              upvalues:
                at (copy, index: 1)
            ]]
            return DateTime.fromUnixTimestamp(at):FormatLocalTime("dddd h:mm A", "en-us")
        end
    )

    if success then
        v3 = string.upper(result) .. " YOUR TIME"
    else
        v3 = ""
    end
end

do
    local v319 = {}

    do
        local function set(key, text)
            --[[
              name: set
              line: 761
              upvalues:
                v319 (copy, index: 1)
            ]]
            if v319[key] ~= text then
                v319[key] = text
                key.label.Text = text
                key.shadow.Text = text
            end
        end
    end

    local function fadeText(textTransparency: number, a325: number)
        --[[
          name: fadeText
          line: 769
          upvalues:
            v74 (copy, index: 1)
            tweenService (copy, index: 2)
        ]]
        for _, v327 in v74 do
            local propertyTable = {TextTransparency = textTransparency}
            tweenService:Create(v327.label, TweenInfo.new(a325), propertyTable):Play()
            local shadow = v327.shadow
            local tweenInfo = TweenInfo.new(a325)
            local propertyTable2 = {TextTransparency = math.max(textTransparency, 0.45)}
            tweenService:Create(shadow, tweenInfo, propertyTable2):Play()
        end
    end

    do
        local function paintSlot(rankKey, out)
            --[[
              name: paintSlot
              line: 776
              upvalues:
                v75 (copy, index: 1)
                updateCountdown2 (copy, index: 2)
                colors (copy, index: 3)
                imageColor3 (copy, index: 4)
            ]]
            local v335 = v75[rankKey]
            local _ = updateCountdown2.ranks[rankKey]
            v335.out = out

            if out then
                v335.img.ImageColor3 = colors.White
                v335.img.ImageTransparency = 0

                return
            end

            v335.img.ImageColor3 = imageColor3
            v335.img.ImageTransparency = 0.15
        end
    end

    local v337 = false
    local removedValue = 0

    local function reveal(rankKey)
        --[[
          name: reveal
          line: 793
          upvalues:
            updateCountdown2 (copy, index: 1)
            color3 (copy, index: 2)
            v337 (ref,  index: 3)
            removedValue (ref,  index: 4)
            v75 (copy, index: 5)
            imageColor3 (copy, index: 6)
            emblem (copy, index: 7)
            UIAssets (copy, index: 8)
            v94 (copy, index: 9)
            v319 (copy, index: 10)
            colors (copy, index: 11)
            v93 (copy, index: 12)
            hero (copy, index: 13)
            instance (copy, index: 14)
            fadeText (copy, index: 15)
            tweenService (copy, index: 16)
            glow (copy, index: 17)
            instance2 (copy, index: 18)
            Sfx (ref,  index: 19)
            volley (copy, index: 20)
            showBanner (copy, index: 21)
            flyer (copy, index: 22)
        ]]
        local rank = updateCountdown2.ranks[rankKey]
        local v342 = rank.color or color3
        local v343 = rankKey == #updateCountdown2.ranks
        v337 = true
        removedValue = rankKey
        local v344 = v75[rankKey]
        local _ = updateCountdown2.ranks[rankKey]
        v344.out = false
        v344.img.ImageColor3 = imageColor3
        v344.img.ImageTransparency = 0.15
        local ranks = UIAssets.Ranks
        emblem.Image = ranks and ranks[string.lower(rank.name)] or rank.img or ""
        emblem.ImageTransparency = 0
        local name = rank.name

        if v319[v94] ~= name then
            v319[v94] = name
            v94.label.Text = name
            v94.shadow.Text = name
        end

        v94.label.TextColor3 = v342:Lerp(colors.White, 0.35)

        for _, v349 in {v94, v93} do
            v349.label.TextTransparency = 0
            v349.shadow.TextTransparency = 0.45
        end

        hero.Position = UDim2.fromOffset(640, 120)
        hero.Visible = true
        instance.Scale = 0.3
        fadeText(1, 0.2)
        local propertyTable = {Scale = 1}
        tweenService:Create(instance, TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out), propertyTable):Play()
        glow.ImageColor3 = v342
        glow.ImageTransparency = 0
        instance2.Scale = 0.4
        local propertyTable2 = {ImageTransparency = 0.55}
        tweenService:Create(glow, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), propertyTable2):Play()
        local propertyTable3 = {Scale = 1.3}
        tweenService:Create(instance2, TweenInfo.new(0.7, Enum.EasingStyle.Back, Enum.EasingDirection.Out), propertyTable3):Play()

        if Sfx then
            pcall(Sfx.PlayUI, "UI/Unlock")
        end

        if v343 then
            task.delay(
                0.15,
                function()
                    --[[
                      line: 820
                      upvalues:
                        Sfx (ref, index: 1)
                    ]]
                    if Sfx then
                        pcall(Sfx.PlayUI, "UI/NewItem_Fanfare")
                    end
                end
            )
        end

        local v353 = v343 and 14 or 8
        local v354 = v343 and 1.35 or 1.1
        volley(v353, 2.4, v342, v354)
        showBanner(rank)

        task.delay(
            3.4,
            function()
                --[[
                  line: 826
                  upvalues:
                    v75 (copy, index: 1)
                    rankKey (copy, index: 2)
                    flyer (copy, index: 3)
                    rank (copy, index: 4)
                    UIAssets (copy, index: 5)
                    hero (copy, index: 6)
                    glow (copy, index: 7)
                    tweenService (copy, index: 8)
                    updateCountdown2 (copy, index: 9)
                    colors (copy, index: 10)
                    Sfx (ref,  index: 11)
                    fadeText (copy, index: 12)
                    v337 (ref,  index: 13)
                    removedValue (ref,  index: 14)
                ]]
                local v355
                local v356 = false
                local v357 = v75[rankKey]
                local vector2 = Vector2.new(430, 120)
                local rank2 = rank

                if const ranks = UIAssets.Ranks then
                    v355 = ranks[string.lower(rank2.name)]

                    if v355 then
                        v355 = flyer
                    else
                        v356 = true
                    end
                else
                    v356 = true
                end

                if v356 then
                    v355 = rank2.img

                    if v355 then
                        v355 = flyer
                    else
                        v355 = ""
                        v355 = flyer
                    end
                end

                flyer.Image = v355
                v355.Position = UDim2.fromOffset(vector2.X, vector2.Y)
                v355.Size = UDim2.fromOffset(180, 180)
                v355.Visible = true
                hero.Visible = false
                glow.ImageTransparency = 1
                local position = v357.cell.Position
                local tweenInfo = TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
                local propertyTable = {Position = position, Size = UDim2.fromOffset(62, 62)}
                tweenService:Create(v355, tweenInfo, propertyTable):Play()
                task.wait(0.55)
                v355.Visible = false
                local v364 = v75[rankKey]
                local _ = updateCountdown2.ranks[rankKey]
                v364.out = true
                v364.img.ImageColor3 = colors.White
                v364.img.ImageTransparency = 0
                v357.scale.Scale = 1.6
                local propertyTable2 = {Scale = 1}
                tweenService:Create(v357.scale, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), propertyTable2):Play()

                if Sfx then
                    pcall(Sfx.PlayUI, "UI/Card_Reveal")
                end

                fadeText(0, 0.35)
                v337 = false
                removedValue = 0
            end
        )
    end

    local ceilingValue = -1
    local v368 = ""
    local v369 = false
    local timestamp = os.clock()
    local timestamp2 = nil
    local v372 = 0
    local v373 = {}

    workspace:GetAttributeChangedSignal("CountdownPreviewAt"):Connect(
        function()
            --[[
              line: 862
              upvalues:
                v369 (ref,  index: 1)
                v368 (ref,  index: 2)
                timestamp2 (ref,  index: 3)
                v373 (copy, index: 4)
            ]]
            v369 = false
            v368 = ""
            timestamp2 = nil
            table.clear(v373)
        end
    )

    step = function(a374)
        --[[
          name: step
          line: 869
          upvalues:
            workspace (copy, index: 1)
            updateCountdown2 (copy, index: 2)
            localPlayer (copy, index: 3)
            updateCountdown (copy, index: 4)
            updateCountdownBig (copy, index: 5)
            updateCountdownBanner (copy, index: 6)
            v75 (copy, index: 7)
            v369 (ref,  index: 8)
            colors (copy, index: 9)
            imageColor3 (copy, index: 10)
            v373 (copy, index: 11)
            removedValue (ref,  index: 12)
            timestamp (copy, index: 13)
            v337 (ref,  index: 14)
            reveal (copy, index: 15)
            v25 (copy, index: 16)
            v26 (copy, index: 17)
            replicatedStorage (copy, index: 18)
            v214 (copy, index: 19)
            paintSky (copy, index: 20)
            setSnow (copy, index: 21)
            v67 (copy, index: 22)
            color3 (copy, index: 23)
            v68 (copy, index: 24)
            v69 (copy, index: 25)
            v319 (copy, index: 26)
            v73 (copy, index: 27)
            ceilingValue (ref,  index: 28)
            tweenService (copy, index: 29)
            Sfx (ref,  index: 30)
            v3 (copy, index: 31)
            clock (copy, index: 32)
            v368 (ref,  index: 33)
            timestamp2 (ref,  index: 34)
            volley (copy, index: 35)
            v372 (ref,  index: 36)
            random (copy, index: 37)
        ]]
        local v375
        local v376
        local serverTimeNow = workspace:GetServerTimeNow()
        local countdownPreview = workspace:GetAttribute("CountdownPreview")
        local countdownPreviewAt = workspace:GetAttribute("CountdownPreviewAt")

        if type(countdownPreview) == "number" and type(countdownPreviewAt) == "number" then
            v375 = updateCountdown2.at - countdownPreview + (serverTimeNow - countdownPreviewAt)
        else
            v375 = serverTimeNow
        end

        local v380 = updateCountdown2.at - v375
        local enabled = localPlayer:GetAttribute("State") ~= "Match"
        updateCountdown.Enabled = enabled
        updateCountdownBig.Enabled = enabled
        updateCountdownBanner.Enabled = enabled

        for rankKey, rank in updateCountdown2.ranks do
            local v384 = updateCountdown2.at - rank.hours * 3600
            local out = v384 <= v375
            local v386 = v75[rankKey]

            if v386.out == nil or not v369 then
                local v387 = v75[rankKey]
                local _ = updateCountdown2.ranks[rankKey]
                v387.out = out

                if out then
                    v387.img.ImageColor3 = colors.White
                    v387.img.ImageTransparency = 0
                else
                    v387.img.ImageColor3 = imageColor3
                    v387.img.ImageTransparency = 0.15
                end
            elseif out and not v386.out and not table.find(v373, rankKey) and removedValue ~= rankKey then
                if not (v375 - v384 < 4) or not (6 < os.clock() - timestamp) then
                    local v389 = v75[rankKey]
                    local _ = updateCountdown2.ranks[rankKey]
                    v389.out = true
                    v389.img.ImageColor3 = colors.White
                    v389.img.ImageTransparency = 0
                else
                    table.insert(v373, rankKey)
                end
            elseif not out and v386.out then
                local v391 = v75[rankKey]
                local _ = updateCountdown2.ranks[rankKey]
                v391.out = false
                v391.img.ImageColor3 = imageColor3
                v391.img.ImageTransparency = 0.15
            end
        end

        v369 = true

        if not v337 and 0 < #v373 then
            local rankKey = table.remove(v373, 1)

            if enabled then
                reveal(rankKey)
            else
                local v394 = v75[rankKey]
                local _ = updateCountdown2.ranks[rankKey]
                v394.out = true
                v394.img.ImageColor3 = colors.White
                v394.img.ImageTransparency = 0
            end
        end

        local v396 = 0
        local v397 = 0

        if 0 < v380 and v380 <= v25 then
            if v26 < v380 then
                local v398 = (v25 - v380) / (v25 - v26)
                v396 = (0.6 * v398) * v398 * (3 - (2 * v398))
            else
                v396 = 0.6 + 0.4 * (1 - (math.max(0, v380 - 60) / (v26 - 60)))
            end

            v397 = not (v380 <= 60) and 0 or 1 - v380 / 60
        elseif v380 <= 0
            and workspace:GetAttribute("CountdownPreviewShipped") ~= true
            and (updateCountdown2.shipped == nil
                or replicatedStorage.Shared:FindFirstChild(updateCountdown2.shipped) == nil)
        then
            v396 = 1
            v397 = 1
        end

        local v399 = os.clock() - timestamp < 0.4 and 1 or math.min(1, a374 * 0.6)
        v214.w += ((v396 - v214.w) * v399)
        v214.d += ((v397 - v214.d) * v399)
        paintSky(v214.w, v214.d)

        if not (0 < v380) then
            if workspace:GetAttribute("CountdownPreviewShipped") == true
                or updateCountdown2.shipped ~= nil
                    and replicatedStorage.Shared:FindFirstChild(updateCountdown2.shipped) ~= nil
            then
                v376 = 0
            else
                v376 = 1
            end
        else
            v376 = math.min(1, v214.w / 0.6) * 0.65 + 0.35
        end

        setSnow(v376)

        if not (0 < v380) then
            if v368 == "final" or v368 == "close" then
                timestamp2 = os.clock()

                if enabled then
                    if Sfx then
                        pcall(Sfx.PlayUI, "Match/Victory")
                    end

                    volley(16, 7, nil, 1.5)
                    task.delay(
                        7.5,
                        function()
                            --[[
                              line: 973
                              upvalues:
                                volley (copy, index: 1)
                            ]]
                            volley(10, 3, nil, 1.8)
                        end
                    )
                end
            end

            if v368 ~= "done" then
                v73.scale.Scale = 0.4
                local propertyTable = {Scale = 1}
                tweenService:Create(v73.scale, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), propertyTable):Play()
            end

            v368 = "done"

            for _, v402 in v75 do
                v402.cell.Visible = false
            end

            v67.holder.Visible = false
            v68.holder.Visible = false
            v69.holder.Visible = true
            v73.holder.Visible = true
            v69.label.TextColor3 = color3
            local text = string.upper(updateCountdown2.title)

            if v319[v69] ~= text then
                v319[v69] = text
                v69.label.Text = text
                v69.shadow.Text = text
            end

            if workspace:GetAttribute("CountdownPreviewShipped") == true
                or updateCountdown2.shipped ~= nil
                    and replicatedStorage.Shared:FindFirstChild(updateCountdown2.shipped) ~= nil
            then
                local v404 = -v380

                if updateCountdown2.OUT_FOR < v404 then
                    return false
                end

                if v319[v73] ~= "OUT NOW!" then
                    v319[v73] = "OUT NOW!"
                    v73.label.Text = "OUT NOW!"
                    v73.shadow.Text = "OUT NOW!"
                end

                v73.label.TextColor3 = color3

                if enabled then
                    local timestamp3 = os.clock()

                    if v372 <= timestamp3 and -v380 < 7200 then
                        v372 = os.clock() + random:NextNumber(25, 40)

                        if timestamp2 == nil or 15 < os.clock() - timestamp2 then
                            volley(5, 2.5, nil, 1.1)
                        end
                    end
                end
            else
                if v319[v73] ~= "SERVERS RESTARTING..." then
                    v319[v73] = "SERVERS RESTARTING..."
                    v73.label.Text = "SERVERS RESTARTING..."
                    v73.shadow.Text = "SERVERS RESTARTING..."
                end

                v73.label.TextColor3 = colors.White
            end

            return true
        end

        local ceilingValue2 = math.ceil(v380)
        local v407 = v380 <= 60 and "final" or v380 <= v26 and "close" or "far"

        for _, v409 in v75 do
            v409.cell.Visible = true
        end

        local v410 = v407 ~= "far"
        v67.label.TextColor3 = if v410 then color3 else colors.White
        v68.label.TextColor3 = if v410 then color3 else colors.White

        if v407 ~= "final" then
            local text = v3

            if v319[v69] ~= text then
                v319[v69] = text
                v69.label.Text = text
                v69.shadow.Text = text
            end

            v69.label.TextColor3 = colors.White
            v67.holder.Visible = true
            v68.holder.Visible = true
            v73.holder.Visible = false
            local v412 = v68
            local text2 = clock(ceilingValue2)

            if v319[v412] ~= text2 then
                v319[v412] = text2
                v412.label.Text = text2
                v412.shadow.Text = text2
            end
        else
            local text3 = string.upper(updateCountdown2.title) .. " IN"

            if v319[v69] ~= text3 then
                v319[v69] = text3
                v69.label.Text = text3
                v69.shadow.Text = text3
            end

            v69.label.TextColor3 = color3
            v67.holder.Visible = false
            v68.holder.Visible = false
            v73.holder.Visible = not v337
            v73.label.TextColor3 = if ceilingValue2 <= 10 then colors.White else color3

            if ceilingValue2 ~= ceilingValue then
                local text = tostring(ceilingValue2)

                if v319[v73] ~= text then
                    v319[v73] = text
                    v73.label.Text = text
                    v73.shadow.Text = text
                end

                v73.scale.Scale = not (ceilingValue2 <= 10) and 1.12 or 1.2
                local propertyTable = {Scale = 1}
                tweenService:Create(v73.scale, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), propertyTable):Play()

                if enabled then
                    local v417 = ceilingValue2 <= 3 and "Match/Countdown_1" or "Match/Countdown_Tick"

                    if Sfx then
                        pcall(Sfx.PlayUI, v417)
                    end
                end
            end
        end

        ceilingValue = ceilingValue2
        v368 = v407

        return true
    end
end

do
    local heartbeatConnection = nil
    local v419 = 0

    heartbeatConnection = runService.Heartbeat:Connect(
        function(deltaTime: number)
            --[[
              line: 1014
              upvalues:
                v419 (ref,  index: 1)
                localPlayer (copy, index: 2)
                snow (copy, index: 3)
                step (copy, index: 4)
                heartbeatConnection (ref,  index: 5)
                LightingController (ref,  index: 6)
                updateCountdownGrade (copy, index: 7)
                v215 (ref,  index: 8)
                lighting (copy, index: 9)
                v179 (copy, index: 10)
                updateCountdown (copy, index: 11)
                updateCountdownBig (copy, index: 12)
                updateCountdownBanner (copy, index: 13)
                updateCountdownSky (copy, index: 14)
                updateCountdownSkyBig (copy, index: 15)
                updateCountdownFx (copy, index: 16)
                countdownSnow (copy, index: 17)
            ]]
            v419 += deltaTime

            if v419 < 0.05 then
                return
            end

            if localPlayer:GetAttribute("Trailer") == true then
                v419 = 0

                if snow.Enabled then
                    snow.Enabled = false
                    snow:Clear()
                end

                return
            end

            local success, result = pcall(step, v419)
            v419 = 0

            if not success or result ~= false then
                if not success then
                    warn("[UpdateCountdown] " .. tostring(result))
                end

                return
            end

            local v423
            local v424, v425, v426, v427 = false, false, false, false

            if heartbeatConnection then
                heartbeatConnection:Disconnect()
            end

            if localPlayer:GetAttribute("State") ~= "Match" then
                if LightingController then
                    local success2, result2 = pcall(LightingController.Current)
                    v423 = success2
                    v423 = v423 and result2 == "Lobby"
                else
                    v423 = true
                end

                v424 = true
            else
                v425 = true
            end

            if v424 then
                if v423 then
                    if v215 then
                        lighting.ClockTime = v179.clock
                        lighting.ColorShift_Top = v179.shiftTop
                        lighting.Brightness = v179.brightness
                        lighting.OutdoorAmbient = v179.outdoor

                        if const atmosphere = lighting:FindFirstChildOfClass("Atmosphere") then
                            atmosphere.Color, atmosphere.Decay, atmosphere.Haze, atmosphere.Density, atmosphere.Glare = v179.atmColor, v179.atmDecay, v179.atmHaze, v179.atmDensity, v179.atmGlare
                        end

                        v426 = true
                    else
                        v427 = true
                    end
                else
                    v425 = true
                end
            end

            if v425 then
                updateCountdownGrade.Enabled = false
                v215 = false
            end

            if v426 then
                if const sunRaysEffect = lighting:FindFirstChildOfClass("SunRaysEffect") then
                    sunRaysEffect.Intensity = v179.rays
                end

                v215 = false
                v427 = true
            end

            if v427 then
                updateCountdownGrade.Enabled = false
            end

            updateCountdown:Destroy()
            updateCountdownBig:Destroy()
            updateCountdownBanner:Destroy()
            updateCountdownSky:Destroy()
            updateCountdownSkyBig:Destroy()
            updateCountdownFx:Destroy()
            updateCountdownGrade:Destroy()
            countdownSnow:Destroy()
        end
    )
end