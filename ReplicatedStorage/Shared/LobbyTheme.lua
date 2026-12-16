local workspace = game:GetService("Workspace")
local v2 = {}
local color3FromRGB = Color3.fromRGB
v2.THEMES = {
    winter = {
        sky = "AuroraGlacier",
        skyMoon = Vector3.new(0.8600000143051147, 0.4699999988079071, -0.20000000298023224),
        lighting = {GeographicLatitude = 50, Brightness = 2.35, EnvironmentDiffuseScale = 0.62, EnvironmentSpecularScale = 0.22, ShadowSoftness = 0.35, Ambient = color3FromRGB(98, 106, 124), OutdoorAmbient = color3FromRGB(126, 138, 162), ColorShift_Top = color3FromRGB(206, 212, 226), ColorShift_Bottom = color3FromRGB(76, 90, 118)},
        effects = {Atmosphere = {Density = 0.27, Offset = 0.05, Glare = 0.05, Haze = 1.45, Color = color3FromRGB(198, 214, 232), Decay = color3FromRGB(148, 166, 198)}, BloomEffect = {Intensity = 0.32, Size = 22, Threshold = 3}, ColorCorrectionEffect = {Brightness = 0, Contrast = 0.06, Saturation = -0.04, TintColor = color3FromRGB(238, 245, 255)}, SunRaysEffect = {Intensity = 0.03, Spread = 0.5}},
        terrain = {colors = {[Enum.Material.Grass] = color3FromRGB(104, 148, 84), [Enum.Material.LeafyGrass] = color3FromRGB(96, 136, 82), [Enum.Material.Ground] = color3FromRGB(128, 108, 90), [Enum.Material.Snow] = color3FromRGB(204, 216, 230)}, water = {WaterTransparency = 0.35, WaterColor = color3FromRGB(48, 102, 124)}},
        snowfall = {rate = 48, mobileRate = 30, size = 0.3, width = 150, height = 38, color = color3FromRGB(226, 232, 240), lifetime = NumberRange.new(8, 10), speed = NumberRange.new(5, 7)},
        capColor = color3FromRGB(212, 222, 234)
    }
}
local v4 = nil

local function season()
    --[[
      name: season
      line: 93
      upvalues:
        v4 (ref, index: 1)
    ]]
    if v4 == nil then
        local season = script.Parent and script.Parent:FindFirstChild("Season")

        local success, Season = pcall(
            function()
                --[[
                  line: 96
                  upvalues:
                    season (copy, index: 1)
                ]]
                local season2 = season
                return require(season2)
            end
        )

        if not success or type(Season) ~= "table" then
            v4 = false
        else
            v4 = Season
        end
    end

    return v4 or nil
end

function v2.Name()
    --[[
      name: Name
      line: 104
      upvalues:
        workspace (copy, index: 1)
        season (copy, index: 2)
    ]]
    local lobbyTheme = workspace:GetAttribute("LobbyTheme")

    if type(lobbyTheme) == "string" and lobbyTheme ~= "" then
        if lobbyTheme == "none" then
            return ""
        end

        return lobbyTheme
    end

    local v11 = season()
    if not v11 then
        return ""
    end

    local current = v11.CURRENT
    local lobbyTheme2 = current and current.lobbyTheme

    if type(lobbyTheme2) ~= "string" then
        return ""
    end

    local success, result = pcall(v11.Phase)

    if success and result == "ended" then
        return ""
    end

    return lobbyTheme2
end

function v2.Get()
    --[[
      name: Get
      line: 125
      upvalues:
        v2 (copy, index: 1)
    ]]
    return v2.THEMES[v2.Name()]
end

function v2.LightingValue(key, a17)
    --[[
      name: LightingValue
      line: 129
      upvalues:
        v2 (copy, index: 1)
    ]]
    local v18 = v2.Get()
    v18 = v18 and v18.lighting[key]

    if v18 ~= nil then
        return v18
    end

    return a17
end

function v2.EffectValue(effectKey, key, a21)
    --[[
      name: EffectValue
      line: 135
      upvalues:
        v2 (copy, index: 1)
    ]]
    local v22 = v2.Get()
    v22 = v22 and v22.effects[effectKey]
    local v23 = v22 and v22[key]
    if v23 ~= nil then
        return v23
    end

    return a21
end

function v2.Changed(a24)
    --[[
      name: Changed
      line: 142
      upvalues:
        workspace (copy, index: 1)
    ]]
    return workspace:GetAttributeChangedSignal("LobbyTheme"):Connect(a24)
end

return v2