local v1
local maxTextSize
local replicatedFirst = game:GetService("ReplicatedFirst")
pcall(
    function()
        --[[
          line: 13
          upvalues:
            replicatedFirst (copy, index: 1)
        ]]
        replicatedFirst:RemoveDefaultLoadingScreen()
    end
)
local timestamp = os.clock()
local players = game:GetService("Players")
local tweenService = game:GetService("TweenService")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local workspace = game:GetService("Workspace")
local localPlayer = players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")
local v12 = false

pcall(
    function()
        --[[
          line: 30
          upvalues:
            v12 (ref, index: 1)
        ]]
        local localPlayerTeleportData = game:GetService("TeleportService"):GetLocalPlayerTeleportData()
        v12 = type(localPlayerTeleportData) == "table" and 0 < (tonumber(localPlayerTeleportData.modSpectate) or 0)
    end
)

pcall(
    function()
        --[[
          line: 34
          upvalues:
            playerGui (copy, index: 1)
        ]]
        playerGui.ScreenOrientation = Enum.ScreenOrientation.LandscapeSensor
    end
)
local v14 = {
    {"3V3 ARENA  ·  BEST OF 5", "ARENA 3V3  ·  AL MEJOR DE 5", "ARENA 3V3  ·  MELHOR DE 5", "АРЕНА 3 НА 3  ·  ДО 3 ПОБЕД", "อารีน่า 3V3  ·  ชนะ 3 ใน 5", "ARÈNE 3V3  ·  AU MEILLEUR DES 5"},
    {"TIP", "CONSEJO", "DICA", "СОВЕТ", "เคล็ดลับ", "ASTUCE"},
    {"LOADING…", "CARGANDO…", "CARREGANDO…", "ЗАГРУЗКА…", "กำลังโหลด…", "CHARGEMENT…"},
    {"ALMOST THERE…", "YA CASI…", "QUASE LÁ…", "ПОЧТИ ГОТОВО…", "ใกล้แล้ว…", "PRESQUE PRÊT…"},
    {"READY!", "¡LISTO!", "PRONTO!", "ГОТОВО!", "พร้อมแล้ว!", "PRÊT !"},
    {"SKIP  ›", "SALTAR  ›", "PULAR  ›", "ПРОПУСТИТЬ  ›", "ข้าม  ›", "PASSER  ›"},
    {
        "Best of 5: win three rounds to take the match. One life per round.",
        "Al mejor de 5: gana tres rondas para llevarte la partida. Una vida por ronda.",
        "Melhor de 5: vença três rodadas para levar a partida. Uma vida por rodada.",
        "До трёх побед: выиграйте три раунда, чтобы взять матч. Одна жизнь на раунд.",
        "ชนะ 3 ใน 5: ชนะสามรอบเพื่อคว้าแมตช์ หนึ่งชีวิตต่อรอบ",
        "Au meilleur des 5 : gagnez trois manches pour remporter la partie. Une vie par manche."
    },
    {
        "Arrows drop over distance. Aim a little high on far targets.",
        "Las flechas caen con la distancia. Apunta un poco más alto a los blancos lejanos.",
        "As flechas caem com a distância. Mire um pouco acima em alvos distantes.",
        "Стрелы падают на расстоянии. По дальним целям цельтесь чуть выше.",
        "ลูกธนูจะตกตามระยะ เล็งสูงขึ้นเล็กน้อยเมื่อยิงเป้าที่อยู่ไกล",
        "Les flèches retombent avec la distance. Visez un peu plus haut sur les cibles lointaines."
    },
    {"Headshots hit much harder. Aim for the head.", "Los tiros a la cabeza pegan mucho más fuerte. Apunta a la cabeza.", "Tiros na cabeça causam muito mais dano. Mire na cabeça.", "Попадания в голову бьют гораздо сильнее. Цельтесь в голову.", "การยิงโดนหัวแรงกว่ามาก เล็งที่หัว", "Les tirs à la tête font bien plus mal. Visez la tête."},
    {"Slide into cover, then jump out swinging.", "Deslízate a cubierto y sal saltando al ataque.", "Deslize até a cobertura e saia pulando no ataque.", "Подкатом в укрытие, затем выпрыгивайте в атаку.", "สไลด์เข้าที่กำบัง แล้วกระโดดออกมาโจมตี", "Glissez à couvert, puis jaillissez en frappant."},
    {
        "When the ring of fire closes in, fight in the middle or burn.",
        "Cuando el anillo de fuego se cierre, pelea en el centro o arde.",
        "Quando o anel de fogo fechar, lute no meio ou queime.",
        "Когда огненное кольцо сжимается, бейтесь в центре или сгорите.",
        "เมื่อวงไฟหดเข้ามา สู้ตรงกลางหรือไม่ก็โดนไฟเผา",
        "Quand l'anneau de feu se resserre, battez-vous au centre ou brûlez."
    },
    {
        "Open LOADOUT and spend your gear points on any mix you like.",
        "Abre EQUIPAMIENTO y gasta tus puntos de equipo como quieras.",
        "Abra EQUIPAMENTO e gaste seus pontos de equipamento como quiser.",
        "Откройте СНАРЯЖЕНИЕ и тратьте очки снаряжения как угодно.",
        "เปิด ชุดอุปกรณ์ แล้วใช้แต้มอุปกรณ์จัดชุดได้ตามใจ",
        "Ouvrez ÉQUIPEMENT et dépensez vos points d'équipement comme vous voulez."
    },
    {
        "Ammo is part of your loadout: bring enough arrows for the round.",
        "La munición es parte de tu equipamiento: lleva flechas suficientes para la ronda.",
        "A munição faz parte do seu equipamento: leve flechas suficientes para a rodada.",
        "Боеприпасы входят в снаряжение: берите достаточно стрел на раунд.",
        "กระสุนเป็นส่วนหนึ่งของชุดอุปกรณ์: พกลูกธนูให้พอสำหรับทั้งรอบ",
        "Les munitions font partie de votre équipement : prenez assez de flèches pour la manche."
    },
    {
        "Hold block with the Iron Sword to soften hits from the front.",
        "Mantén el bloqueo con la Espada de Hierro para amortiguar los golpes de frente.",
        "Segure o bloqueio com a Espada de Ferro para amortecer golpes de frente.",
        "Держите блок Железным мечом, чтобы смягчать удары спереди.",
        "กดค้างเพื่อป้องกันด้วยดาบเหล็ก ลดความแรงของการโจมตีจากด้านหน้า",
        "Maintenez la parade avec l'Épée de fer pour amortir les coups de face."
    },
    {"Throwing knives: 5 per round. Make them count.", "Cuchillos arrojadizos: 5 por ronda. Que cuenten.", "Facas de arremesso: 5 por rodada. Faça valer.", "Метательные ножи: 5 за раунд. Не тратьте зря.", "มีดขว้าง: 5 เล่มต่อรอบ ใช้ให้คุ้ม", "Couteaux de lancer : 5 par manche. Ne les gâchez pas."},
    {"Practise on the dummies in the lobby's training range.", "Practica con los muñecos en la zona de entrenamiento del lobby.", "Pratique nos bonecos na área de treino do lobby.", "Тренируйтесь на манекенах на полигоне в лобби.", "ฝึกกับหุ่นในลานฝึกของล็อบบี้", "Entraînez-vous sur les mannequins du terrain d'entraînement du lobby."}
}

pcall(
    function()
        --[[
          line: 59
          upvalues:
            runService (copy, index: 1)
            workspace (copy, index: 2)
            v14 (copy, index: 3)
        ]]
        local sourceLocaleId
        local localizationService = game:GetService("LocalizationService")

        if localizationService:FindFirstChild("TribesLoading") then
            return
        end

        local v17 = {"es", "pt", "ru", "th", "fr"}
        local v18 = if runService:IsStudio() then workspace:GetAttribute("LocTest") else nil
        local entries = {}

        for _, v21 in v14 do
            local values = {}

            for v23, v24 in v17 do
                values[v24] = v21[v23 + 1]

                if v24 == v18 then
                    values["en-us"] = v21[v23 + 1]
                end
            end

            table.insert(entries, {Key = "", Context = "", Example = "", Source = v21[1], Values = values})
        end

        local tribesLoading = Instance.new("LocalizationTable")
        tribesLoading.Name = "TribesLoading"

        if type(v18) ~= "string" or not table.find(v17, v18) then
            sourceLocaleId = "en-us"
        else
            sourceLocaleId = "zz-zz"
        end

        tribesLoading.SourceLocaleId = sourceLocaleId
        tribesLoading:SetEntries(entries)
        tribesLoading.Parent = localizationService
    end
)

local function touchLayout()
    --[[
      name: touchLayout
      line: 85
      upvalues:
        userInputService (copy, index: 1)
    ]]
    if not userInputService.TouchEnabled then
        return false
    end

    if not userInputService.KeyboardEnabled or not userInputService.MouseEnabled then
        return true
    end

    local success, isTouch = pcall(
        function()
            --[[
              line: 92
              upvalues:
                userInputService (copy, index: 1)
            ]]
            return userInputService.PreferredInput == Enum.PreferredInput.Touch
        end
    )

    return success and (isTouch == true)
end

if userInputService.TouchEnabled then
    if not userInputService.KeyboardEnabled or not userInputService.MouseEnabled then
        v1 = true
    else
        local success, isTouch = pcall(
            function()
                --[[
                  line: 92
                  upvalues:
                    userInputService (copy, index: 1)
                ]]
                return userInputService.PreferredInput == Enum.PreferredInput.Touch
            end
        )
        v1 = success
        v1 = v1 and isTouch == true
    end
else
    v1 = false
end

local fontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Heavy)
local fontFace2 = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold)
local fontFace3 = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.ExtraBold)
local fontFace4 = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.SemiBold)
local color3 = Color3.fromRGB(6, 7, 10)
local color32 = Color3.fromRGB(40, 150, 255)
local color33 = Color3.fromRGB(236, 240, 247)

local function new(a39: string, properties, a41)
    --[[
      name: new
      line: 107
    ]]
    local parent = Instance.new(a39)

    for v43, v44 in properties do
        if v43 ~= "Parent" then
            parent[v43] = v44
        end
    end

    if parent:IsA("GuiObject") then
        parent.BorderSizePixel = 0
    end

    if a41 then
        for _, uiComponent in a41 do
            uiComponent.Parent = parent
        end
    end

    if properties.Parent then
        parent.Parent = properties.Parent
    end

    return parent
end

local function tween(instance: Instance, a49: number?, propertyTable, a51, a52)
    --[[
      name: tween
      line: 128
      upvalues:
        tweenService (copy, index: 1)
    ]]
    local newTweenInfo = TweenInfo.new
    local v54 = a51 or Enum.EasingStyle.Quint
    local v55 = a52 or Enum.EasingDirection.Out
    local tween = tweenService:Create(instance, newTweenInfo(a49, v54, v55), propertyTable)
    tween:Play()

    return tween
end

local v57 = {Name = "TR_Loading", DisplayOrder = 100, IgnoreGuiInset = true, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = playerGui}
local parent = Instance.new("ScreenGui")

for v59, v60 in v57 do
    if v59 ~= "Parent" then
        parent[v59] = v60
    end
end

if parent:IsA("GuiObject") then
    parent.BorderSizePixel = 0
end

if v57.Parent then
    parent.Parent = v57.Parent
end

parent.ScreenInsets = Enum.ScreenInsets.None
local properties = {Active = true, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), Parent = parent}
local v62 = {}
local v63 = {Rotation = 90, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(26, 30, 40)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(14, 16, 22)), ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 7, 10))})}
local uiGradient = Instance.new("UIGradient")

for v65, v66 in v63 do
    local v67 = v66
    local v68 = v65

    if v68 ~= "Parent" then
        uiGradient[v68] = v67
    end
end

if uiGradient:IsA("GuiObject") then
    uiGradient.BorderSizePixel = 0
end

if v63.Parent then
    uiGradient.Parent = v63.Parent
end

v62[1] = uiGradient
local instance4 = new("Frame", properties, v62)
local vector2 = if v1 then Vector2.new(1280, 600) else Vector2.new(1600, 900)
local v71 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = parent}
local parent2 = Instance.new("Frame")

for v73, v74 in v71 do
    if v73 ~= "Parent" then
        parent2[v73] = v74
    end
end

if parent2:IsA("GuiObject") then
    parent2.BorderSizePixel = 0
end

if v71.Parent then
    parent2.Parent = v71.Parent
end

local v75 = {Parent = parent2}
local uiScale = Instance.new("UIScale")

for v77, frame in v75 do
    local frame2 = frame

    if v77 ~= "Parent" then
        uiScale[v77] = frame2
    end
end

if uiScale:IsA("GuiObject") then
    uiScale.BorderSizePixel = 0
end

if v75.Parent then
    uiScale.Parent = v75.Parent
end

local camera = workspace.CurrentCamera
local v81 = camera and camera.ViewportSize or vector2
local scale = math.clamp(math.min(v81.X / vector2.X, v81.Y / vector2.Y), 0.4, 1.6)
uiScale.Scale = scale
parent2.Size = UDim2.fromScale(1 / scale, 1 / scale)
local v83 = workspace.CurrentCamera

v83 = v83
    and workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(
        function()
            --[[
              name: rescale
              line: 163
              upvalues:
                workspace (copy, index: 1)
                vector2 (copy, index: 2)
                uiScale (copy, index: 3)
                parent2 (copy, index: 4)
            ]]
            local camera = workspace.CurrentCamera
            local v85 = camera and camera.ViewportSize or vector2
            local scale = math.clamp(math.min(v85.X / vector2.X, v85.Y / vector2.Y), 0.4, 1.6)
            uiScale.Scale = scale
            parent2.Size = UDim2.fromScale(1 / scale, 1 / scale)
        end
    )

local v87 = {BackgroundTransparency = 1, Size = UDim2.fromOffset(1, 1), Parent = parent2}
local frame = Instance.new("Frame")

for v89, v90 in v87 do
    local v91 = v90
    local v92 = v89

    if v92 ~= "Parent" then
        frame[v92] = v91
    end
end

if frame:IsA("GuiObject") then
    frame.BorderSizePixel = 0
end

if v87.Parent then
    frame.Parent = v87.Parent
end

local v93 = {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.4), Size = UDim2.fromOffset(1100, 300), Parent = parent2}
local parent3 = Instance.new("Frame")

for v95, v96 in v93 do
    local v97 = v95

    if v97 ~= "Parent" then
        parent3[v97] = v96
    end
end

if parent3:IsA("GuiObject") then
    parent3.BorderSizePixel = 0
end

if v93.Parent then
    parent3.Parent = v93.Parent
end

local v98 = {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromOffset(560, 116), Parent = parent3}
local parent4 = Instance.new("Frame")

for v100, v101 in v98 do
    if v100 ~= "Parent" then
        parent4[v100] = v101
    end
end

if parent4:IsA("GuiObject") then
    parent4.BorderSizePixel = 0
end

if v98.Parent then
    parent4.Parent = v98.Parent
end

local v102 = {Scale = 1.9, Parent = parent4}
local instance = Instance.new("UIScale")

for v104, v105 in v102 do
    if v104 ~= "Parent" then
        instance[v104] = v105
    end
end

if instance:IsA("GuiObject") then
    instance.BorderSizePixel = 0
end

if v102.Parent then
    instance.Parent = v102.Parent
end

local v106 = {BackgroundTransparency = 1, Text = "TRIBES", AutoLocalize = false, TextSize = 100, TextTransparency = 0.7, Position = UDim2.fromOffset(4, 7), Size = UDim2.fromScale(1, 1), FontFace = fontFace, TextColor3 = Color3.new(0, 0, 0), Parent = parent4}
local textLabel = Instance.new("TextLabel")

for v108, v109 in v106 do
    if v108 ~= "Parent" then
        textLabel[v108] = v109
    end
end

if textLabel:IsA("GuiObject") then
    textLabel.BorderSizePixel = 0
end

if v106.Parent then
    textLabel.Parent = v106.Parent
end

new("TextLabel", {BackgroundTransparency = 1, Text = "TRIBES", AutoLocalize = false, TextSize = 100, Size = UDim2.fromScale(1, 1), FontFace = fontFace, TextColor3 = Color3.new(1, 1, 1), Parent = parent4}, {})
local properties2 = {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 238), Size = UDim2.fromOffset(180, 6), BackgroundColor3 = color32, Parent = parent3}
local v111 = {}
local v112 = {CornerRadius = UDim.new(1, 0)}
local uiCorner = Instance.new("UICorner")

for v114, udim in v112 do
    if v114 ~= "Parent" then
        uiCorner[v114] = udim
    end
end

if uiCorner:IsA("GuiObject") then
    uiCorner.BorderSizePixel = 0
end

if v112.Parent then
    uiCorner.Parent = v112.Parent
end

v111[1] = uiCorner
new("Frame", properties2, v111)
local properties3 = {BackgroundTransparency = 1, Text = "3V3 ARENA  ·  BEST OF 5", TextSize = 28, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 262), Size = UDim2.fromOffset(900, 36), FontFace = fontFace2, TextColor3 = color33, Parent = parent3}
local v117 = {}
local v118 = {Thickness = 2, Transparency = 0.3, Color = color3}
local uiStroke = Instance.new("UIStroke")

for v120, v121 in v118 do
    if v120 ~= "Parent" then
        uiStroke[v120] = v121
    end
end

if uiStroke:IsA("GuiObject") then
    uiStroke.BorderSizePixel = 0
end

if v118.Parent then
    uiStroke.Parent = v118.Parent
end

v117[1] = uiStroke
new("TextLabel", properties3, v117)
local v122 = {
    "Best of 5: win three rounds to take the match. One life per round.",
    "Arrows drop over distance. Aim a little high on far targets.",
    "Headshots hit much harder. Aim for the head.",
    "Slide into cover, then jump out swinging.",
    "When the ring of fire closes in, fight in the middle or burn.",
    "Open LOADOUT and spend your gear points on any mix you like.",
    "Ammo is part of your loadout: bring enough arrows for the round.",
    "Hold block with the Iron Sword to soften hits from the front.",
    "Throwing knives: 5 per round. Make them count.",
    "Practise on the dummies in the lobby's training range."
}
local v123 = v1 and 760 or 900
local properties4 = {BackgroundTransparency = 0.25, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -112), Size = UDim2.fromOffset(v123, 58), BackgroundColor3 = Color3.fromRGB(20, 22, 28), Parent = parent2}
local v125 = {}
local v126 = {CornerRadius = UDim.new(0, 12)}
local uiCorner2 = Instance.new("UICorner")

for v128, udim in v126 do
    if v128 ~= "Parent" then
        uiCorner2[v128] = udim
    end
end

if uiCorner2:IsA("GuiObject") then
    uiCorner2.BorderSizePixel = 0
end

if v126.Parent then
    uiCorner2.Parent = v126.Parent
end

local v130 = {Thickness = 2, Transparency = 0.7, Color = color33}
local uiStroke2 = Instance.new("UIStroke")

for v132, v133 in v130 do
    if v132 ~= "Parent" then
        uiStroke2[v132] = v133
    end
end

if uiStroke2:IsA("GuiObject") then
    uiStroke2.BorderSizePixel = 0
end

if v130.Parent then
    uiStroke2.Parent = v130.Parent
end

v125[1], v125[2] = uiCorner2, uiStroke2
local parent5 = new("Frame", properties4, v125)
local v135 = {BackgroundTransparency = 1, Text = "TIP", TextSize = 24, Position = UDim2.fromOffset(18, 0), Size = UDim2.new(0, 60, 1, 0), FontFace = fontFace, TextColor3 = color32, Parent = parent5}
textLabel = Instance.new("TextLabel")

for v136, v137 in v135 do
    if v136 ~= "Parent" then
        textLabel[v136] = v137
    end
end

if textLabel:IsA("GuiObject") then
    textLabel.BorderSizePixel = 0
end

if v135.Parent then
    textLabel.Parent = v135.Parent
end

local v138 = {BackgroundTransparency = 1, TextWrapped = true, TextSize = 19, Position = UDim2.fromOffset(84, 0), Size = UDim2.new(1, -102, 1, 0), Text = v122[math.random(1, #v122)], FontFace = fontFace4, TextColor3 = color33, TextXAlignment = Enum.TextXAlignment.Left, Parent = parent5}
textLabel = Instance.new("TextLabel")

for v139, v140 in v138 do
    if v139 ~= "Parent" then
        textLabel[v139] = v140
    end
end

if textLabel:IsA("GuiObject") then
    textLabel.BorderSizePixel = 0
end

if v138.Parent then
    textLabel.Parent = v138.Parent
end

local properties5 = {BackgroundTransparency = 0.2, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -62), Size = UDim2.fromOffset(v123, 14), BackgroundColor3 = color3, Parent = parent2}
local v142 = {}
local v143 = {CornerRadius = UDim.new(1, 0)}
local uiCorner3 = Instance.new("UICorner")

for v145, udim in v143 do
    if v145 ~= "Parent" then
        uiCorner3[v145] = udim
    end
end

if uiCorner3:IsA("GuiObject") then
    uiCorner3.BorderSizePixel = 0
end

if v143.Parent then
    uiCorner3.Parent = v143.Parent
end

local v147 = {Thickness = 2, Transparency = 0.6, Color = color33}
local uiStroke3 = Instance.new("UIStroke")

for v149, v150 in v147 do
    if v149 ~= "Parent" then
        uiStroke3[v149] = v150
    end
end

if uiStroke3:IsA("GuiObject") then
    uiStroke3.BorderSizePixel = 0
end

if v147.Parent then
    uiStroke3.Parent = v147.Parent
end

v142[1], v142[2] = uiCorner3, uiStroke3
local parent6 = new("Frame", properties5, v142)
local properties6 = {Size = UDim2.fromScale(0.04, 1), BackgroundColor3 = Color3.new(1, 1, 1), Parent = parent6}
local v153 = {}
local v154 = {CornerRadius = UDim.new(1, 0)}
local uiCorner4 = Instance.new("UICorner")

for v156, udim in v154 do
    if v156 ~= "Parent" then
        uiCorner4[v156] = udim
    end
end

if uiCorner4:IsA("GuiObject") then
    uiCorner4.BorderSizePixel = 0
end

if v154.Parent then
    uiCorner4.Parent = v154.Parent
end

local v158 = {Color = ColorSequence.new(Color3.fromRGB(90, 180, 255), Color3.fromRGB(28, 132, 246))}
local uiGradient2 = Instance.new("UIGradient")

for v160, v161 in v158 do
    if v160 ~= "Parent" then
        uiGradient2[v160] = v161
    end
end

if uiGradient2:IsA("GuiObject") then
    uiGradient2.BorderSizePixel = 0
end

if v158.Parent then
    uiGradient2.Parent = v158.Parent
end

v153[1], v153[2] = uiCorner4, uiGradient2
local instance5 = new("Frame", properties6, v153)
local v163 = {BackgroundTransparency = 1, Text = "LOADING…", TextSize = 16, AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -28), Size = UDim2.fromOffset(900, 24), FontFace = fontFace3, TextColor3 = Color3.fromRGB(130, 138, 156), Parent = parent2}
local textLabel2 = Instance.new("TextLabel")

for v165, v166 in v163 do
    if v165 ~= "Parent" then
        textLabel2[v165] = v166
    end
end

if textLabel2:IsA("GuiObject") then
    textLabel2.BorderSizePixel = 0
end

if v163.Parent then
    textLabel2.Parent = v163.Parent
end

local loadingSkipped = false
local v168 = false
local properties7 = {Name = "Skip", BackgroundTransparency = 1, AutoButtonColor = false, Text = "SKIP  ›", TextScaled = true, TextTransparency = 1, Visible = false, AnchorPoint = Vector2.new(1, 1), Position = if v1 then UDim2.new(1, -70, 1, -40) else UDim2.new(1, -36, 1, -36), Size = if v1 then UDim2.fromOffset(210, 80) else UDim2.fromOffset(180, 62)}
properties7.BackgroundColor3 = Color3.fromRGB(28, 132, 246)
properties7.FontFace = fontFace
properties7.TextColor3 = color33
properties7.Parent = parent2
local v170 = {}
local v171 = {CornerRadius = UDim.new(1, 0)}
local uiCorner5 = Instance.new("UICorner")

for v173, udim in v171 do
    if v173 ~= "Parent" then
        uiCorner5[v173] = udim
    end
end

if uiCorner5:IsA("GuiObject") then
    uiCorner5.BorderSizePixel = 0
end

if v171.Parent then
    uiCorner5.Parent = v171.Parent
end

local v175 = {MinTextSize = 14}

if v1 then
    maxTextSize = 34
else
    maxTextSize = 28
end

v175.MaxTextSize = maxTextSize
local uiTextSizeConstraint = Instance.new("UITextSizeConstraint")

for v177, v178 in v175 do
    if v177 ~= "Parent" then
        uiTextSizeConstraint[v177] = v178
    end
end

if uiTextSizeConstraint:IsA("GuiObject") then
    uiTextSizeConstraint.BorderSizePixel = 0
end

if v175.Parent then
    uiTextSizeConstraint.Parent = v175.Parent
end

local v179 = {PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14)}
local uiPadding = Instance.new("UIPadding")

for v181, udim in v179 do
    if v181 ~= "Parent" then
        uiPadding[v181] = udim
    end
end

if uiPadding:IsA("GuiObject") then
    uiPadding.BorderSizePixel = 0
end

if v179.Parent then
    uiPadding.Parent = v179.Parent
end

v170[1], v170[2], v170[3] = uiCorner5, uiTextSizeConstraint, uiPadding
local instance2 = new("TextButton", properties7, v170)
local v184 = {Thickness = 3, Transparency = 1, Color = color32, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = instance2}
local instance3 = Instance.new("UIStroke")

for v186, v187 in v184 do
    if v186 ~= "Parent" then
        instance3[v186] = v187
    end
end

if instance3:IsA("GuiObject") then
    instance3.BorderSizePixel = 0
end

if v184.Parent then
    instance3.Parent = v184.Parent
end

local function footer()
    --[[
      name: footer
      line: 349
      upvalues:
        uiScale (copy, index: 1)
        parent2 (copy, index: 2)
        instance2 (copy, index: 3)
        v1 (copy, index: 4)
        v123 (copy, index: 5)
        parent5 (copy, index: 6)
        parent6 (copy, index: 7)
        textLabel2 (copy, index: 8)
    ]]
    local v189 = math.max(uiScale.Scale, 0.01)
    local v190 = parent2.AbsoluteSize.X / v189

    if v190 < 10 then
        return
    end

    local v191 = (instance2.AbsolutePosition.X - parent2.AbsolutePosition.X) / v189

    if instance2.AbsoluteSize.X < 1 then
        local v192 = v1 and 280 or 216
        v191 = v190 - v192
    end

    local v193 = math.min(v190 - 40, v191 - 16)
    local v194 = math.min(v123, v193 - 40)
    local v195 = math.max((v194 / 2) + 40, (math.min(v190 / 2, v193 - (v194 / 2))))
    parent5.Size = UDim2.fromOffset(v194, 58)
    parent5.Position = UDim2.new(0, v195, 1, -112)
    parent6.Size = UDim2.fromOffset(v194, 14)
    parent6.Position = UDim2.new(0, v195, 1, -62)
    textLabel2.Size = UDim2.fromOffset(v194, 24)
    textLabel2.Position = UDim2.new(0, v195, 1, -28)
end

footer()
parent2:GetPropertyChangedSignal("AbsoluteSize"):Connect(footer)
instance2:GetPropertyChangedSignal("AbsolutePosition"):Connect(footer)

task.delay(
    0.6,
    function()
        --[[
          line: 373
          upvalues:
            v168 (ref,  index: 1)
            instance2 (copy, index: 2)
            tweenService (copy, index: 3)
            instance3 (copy, index: 4)
        ]]
        if v168 then
            return
        end

        instance2.Visible = true
        local propertyTable = {BackgroundTransparency = 0.1, TextTransparency = 0}
        tweenService:Create(instance2, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), propertyTable):Play()
        local propertyTable2 = {Transparency = 0}
        tweenService:Create(instance3, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), propertyTable2):Play()
    end
)

instance2.Activated:Connect(
    function()
        --[[
          line: 381
          upvalues:
            loadingSkipped (ref, index: 1)
        ]]
        loadingSkipped = true
    end
)

local inputBeganConnection = userInputService.InputBegan:Connect(
    function(input: InputObject)
        --[[
          line: 384
          upvalues:
            instance2 (copy, index: 1)
            loadingSkipped (ref,  index: 2)
        ]]
        if instance2.Visible
            and (input.KeyCode == Enum.KeyCode.Space
                or input.KeyCode == Enum.KeyCode.Return
                or input.KeyCode == Enum.KeyCode.ButtonA)
        then
            loadingSkipped = true
        end
    end
)

instance.Scale = 2.4
local propertyTable = {Scale = 1.9}
local back = Enum.EasingStyle.Back
local newTweenInfo = TweenInfo.new
local easingStyle = back or Enum.EasingStyle.Quint
tweenService:Create(instance, newTweenInfo(0.5, easingStyle, Enum.EasingDirection.Out), propertyTable):Play()

local function characterReady()
    --[[
      name: characterReady
      line: 395
      upvalues:
        runService (copy, index: 1)
        workspace (copy, index: 2)
        v12 (ref,  index: 3)
        localPlayer (copy, index: 4)
        timestamp (copy, index: 5)
    ]]
    if runService:IsStudio() and workspace:GetAttribute("UIHoldLoading") == true then
        return false
    end

    if not v12 then
        return localPlayer.Character ~= nil
    end

    local spectating = localPlayer:GetAttribute("Spectating")

    return localPlayer.Character ~= nil or spectating ~= nil and spectating ~= "" or 4 <= os.clock() - timestamp
end

local v206 = 0.04

local renderSteppedConnection = runService.RenderStepped:Connect(
    function(deltaTime: number)
        --[[
          line: 410
          upvalues:
            frame (copy, index: 1)
            timestamp (copy, index: 2)
            characterReady (copy, index: 3)
            textLabel2 (copy, index: 4)
            localPlayer (copy, index: 5)
            v206 (ref,  index: 6)
            instance5 (copy, index: 7)
        ]]
        local v209
        frame.Rotation = (frame.Rotation + (deltaTime * 3)) % 360
        local elapsedTime = os.clock() - timestamp

        if characterReady() then
            v209 = 1
            textLabel2.Text = "READY!"

            if not localPlayer:GetAttribute("CharacterAtMs") then
                localPlayer:SetAttribute("CharacterAtMs", (math.floor(elapsedTime * 1000)))
            end
        else
            local text
            v209 = (1 - math.exp(-elapsedTime / 4)) * 0.75 + 0.1

            if not (elapsedTime < 2) then
                text = "ALMOST THERE…"
            else
                text = "LOADING…"
            end

            textLabel2.Text = text
        end

        v206 += ((v209 - v206) * math.min(1, deltaTime * 6))
        instance5.Size = UDim2.fromScale(math.clamp(v206, 0.04, 1), 1)
    end
)

local v212 = runService:IsStudio() and workspace:GetAttribute("UIHoldLoading") == true and 120 or 25
local v213 = timestamp + v212

while not loadingSkipped and not characterReady() do
    if not (os.clock() < v213) then
        break
    end

    task.wait()
end

v168 = true
renderSteppedConnection:Disconnect()
inputBeganConnection:Disconnect()

if v83 then
    v83:Disconnect()
end

localPlayer:SetAttribute("LoadingShownMs", (math.floor((os.clock() - timestamp) * 1000)))
localPlayer:SetAttribute("LoadingSkipped", loadingSkipped)
instance4.Active = false

for _, descendant in parent:GetDescendants() do
    if descendant:IsA("TextLabel") or descendant:IsA("TextButton") then
        local propertyTable2 = {TextTransparency = 1, BackgroundTransparency = 1}
        tweenService:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), propertyTable2):Play()
    elseif descendant:IsA("Frame") then
        local propertyTable3 = {BackgroundTransparency = 1}
        tweenService:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), propertyTable3):Play()
    elseif descendant:IsA("UIStroke") then
        local propertyTable4 = {Transparency = 1}
        tweenService:Create(descendant, TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), propertyTable4):Play()
    end
end

task.wait(0.3)
parent:Destroy()