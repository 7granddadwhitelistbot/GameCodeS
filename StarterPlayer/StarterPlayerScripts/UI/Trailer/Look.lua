local contentProvider = game:GetService("ContentProvider")
local lighting = game:GetService("Lighting")
local replicatedStorage = game:GetService("ReplicatedStorage")
local Ease = require(script.Parent:WaitForChild("Ease"))
local v5 = {}
local v6 = {"ClockTime", "Brightness", "Ambient", "OutdoorAmbient", "ExposureCompensation", "EnvironmentDiffuseScale", "EnvironmentSpecularScale", "ShadowSoftness", "GeographicLatitude", "ColorShift_Top", "ColorShift_Bottom", "FogColor", "FogStart", "FogEnd"}
local v7 = {Sky = true, Atmosphere = true, BloomEffect = true, ColorCorrectionEffect = true, SunRaysEffect = true}
local v8 = {ClockTime = 0.4, Brightness = 1, ExposureCompensation = -0.3, Ambient = Color3.fromRGB(40, 48, 80), OutdoorAmbient = Color3.fromRGB(62, 74, 112), FogColor = Color3.fromRGB(30, 40, 70)}
local v9 = nil

local function preset()
    --[[
      name: preset
      line: 48
      upvalues:
        replicatedStorage (copy, index: 1)
    ]]
    local lighting = replicatedStorage:FindFirstChild("Lighting")
    return lighting and lighting:FindFirstChild("AuroraGlacier")
end

function v5.Preload()
    --[[
      name: Preload
      line: 53
      upvalues:
        replicatedStorage (copy, index: 1)
        contentProvider (copy, index: 2)
    ]]
    local lighting = replicatedStorage:FindFirstChild("Lighting")
    local auroraGlacier = lighting and lighting:FindFirstChild("AuroraGlacier")
    if not auroraGlacier then
        return
    end

    local contentIdList = {}

    for _, descendant in auroraGlacier:GetDescendants() do
        if descendant:IsA("Sky") then
            for _, v18 in {"SkyboxBk", "SkyboxDn", "SkyboxFt", "SkyboxLf", "SkyboxRt", "SkyboxUp", "MoonTextureId", "StarsTextureId"} do
                local v19 = descendant[v18]

                if type(v19) == "string" and v19 ~= "" then
                    table.insert(contentIdList, v19)
                end
            end
        end
    end

    if 0 < #contentIdList then
        task.spawn(
            function()
                --[[
                  line: 70
                  upvalues:
                    contentProvider (copy, index: 1)
                    contentIdList (copy, index: 2)
                ]]
                pcall(
                    function()
                        --[[
                          line: 71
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

function v5.Open(a20)
    --[[
      name: Open
      line: 78
      upvalues:
        v9 (ref,  index: 1)
        replicatedStorage (copy, index: 2)
        v8 (copy, index: 3)
        v6 (copy, index: 4)
        lighting (copy, index: 5)
        v7 (copy, index: 6)
    ]]
    if v9 then
        return
    end

    local v21 = {swapped = false, from = {}, to = {}, lobbyKids = {}, ours = {}}
    v9 = v21
    local lighting2 = replicatedStorage:FindFirstChild("Lighting")
    local auroraGlacier = lighting2 and lighting2:FindFirstChild("AuroraGlacier")
    local v24 = {}

    if auroraGlacier then
        for v25, attribute in auroraGlacier:GetAttributes() do
            v24[v25] = attribute
        end
    else
        for v27, v28 in v8 do
            v24[v27] = v28
        end
    end

    for _, v30 in v6 do
        local success, result = pcall(
            function()
                --[[
                  line: 97
                  upvalues:
                    lighting (copy, index: 1)
                    v30 (copy, index: 2)
                ]]
                return lighting[v30]
            end
        )
        if success then
            v21.from[v30] = result
            local v33 = v24[v30]

            if v33 ~= nil and typeof(v33) == typeof(result) then
                v21.to[v30] = v33
            end
        end
    end

    for _, child in lighting:GetChildren() do
        if v7[child.ClassName] and child:GetAttribute("TrailerOwned") ~= true then
            table.insert(v21.lobbyKids, child)
        end
    end

    if auroraGlacier then
        for _, child in auroraGlacier:GetChildren() do
            if v7[child.ClassName] then
                local child2 = child:Clone()
                child2:SetAttribute("TrailerOwned", true)
                table.insert(v21.ours, child2)
            end
        end
    end

    local trailerDof = Instance.new("DepthOfFieldEffect")
    trailerDof.Name = "TrailerDOF"
    trailerDof:SetAttribute("TrailerOwned", true)
    trailerDof.Enabled = false
    trailerDof.FarIntensity = 0.55
    trailerDof.NearIntensity = 0.35
    trailerDof.Parent = lighting
    v21.dof = trailerDof
    local trailerBlur = Instance.new("BlurEffect")
    trailerBlur.Name = "TrailerBlur"
    trailerBlur:SetAttribute("TrailerOwned", true)
    trailerBlur.Enabled = false
    trailerBlur.Size = 0
    trailerBlur.Parent = lighting
    v21.blur = trailerBlur
end

local function setSwapped(swapped2, swapped: boolean)
    --[[
      name: setSwapped
      line: 141
      upvalues:
        lighting (copy, index: 1)
    ]]
    if swapped2.swapped == swapped or #swapped2.ours == 0 then
        return
    end

    swapped2.swapped = swapped

    for _, lobbyKid in swapped2.lobbyKids do
        pcall(
            function()
                --[[
                  line: 147
                  upvalues:
                    lobbyKid (copy, index: 1)
                    swapped (copy, index: 2)
                    lighting (copy, index: 3)
                ]]
                lobbyKid.Parent = if swapped then nil else lighting
            end
        )
    end

    for _, our in swapped2.ours do
        our.Parent = if swapped then lighting else nil
    end
end

local function mix(startValue, targetValue, alpha)
    --[[
      name: mix
      line: 156
    ]]
    if type(startValue) == "number" then
        return startValue + ((targetValue - startValue) * alpha)
    end

    if typeof(startValue) == "Color3" then
        return startValue:Lerp(targetValue, alpha)
    end

    if 0.5 <= alpha then
        return targetValue
    end

    return startValue
end

function v5.Night(a52)
    --[[
      name: Night
      line: 166
      upvalues:
        Ease (copy, index: 1)
    ]]
    return Ease.smooth(Ease.seg(a52, 0.3, 1.1))
end

local function dip(a54)
    --[[
      name: dip
      line: 169
      upvalues:
        Ease (copy, index: 1)
    ]]
    if a54 < 0.95 then
        return Ease.smooth(Ease.seg(a54, 0.6, 0.35))
    end

    return 1 - Ease.smooth(Ease.seg(a54, 0.95, 0.5))
end

function v5.render(a55)
    --[[
      name: render
      line: 176
      upvalues:
        v9 (ref,  index: 1)
        v5 (copy, index: 2)
        Ease (copy, index: 3)
        dip (copy, index: 4)
        lighting (copy, index: 5)
        setSwapped (copy, index: 6)
    ]]
    local swapped = v9
    if not swapped then
        return
    end

    local alpha = v5.Night(a55)

    for v58, targetValue in swapped.to do
        local v60
        local v61
        local startValue = swapped.from[v58]

        if v58 == "ClockTime" then
            local v63 = if targetValue < startValue then targetValue + 24 else targetValue
            v60 = (startValue + ((v63 - startValue) * alpha)) % 24
        else
            local v64

            if type(startValue) == "number" then
                v64 = startValue + (targetValue - startValue) * alpha
            elseif typeof(startValue) == "Color3" then
                v64 = startValue:Lerp(targetValue, alpha)
            else
                v64 = if 0.5 <= alpha then targetValue else startValue
            end

            v60 = v64
        end

        if v58 == "ExposureCompensation" then
            v61 = Ease.lerp(v60, -2, dip(a55))
        else
            v61 = v60
        end

        pcall(
            function()
                --[[
                  line: 198
                  upvalues:
                    lighting (copy, index: 1)
                    v58 (copy, index: 2)
                    v61 (ref,  index: 3)
                ]]
                if lighting[v58] ~= v61 then
                    lighting[v58] = v61
                end
            end
        )
    end

    if swapped.to.ExposureCompensation == nil then
        local exposureCompensation = swapped.from.ExposureCompensation or 0
        lighting.ExposureCompensation = Ease.lerp(exposureCompensation, -2, dip(a55))
    end

    setSwapped(swapped, 0.95 <= a55)
end

function v5.shot(a66, a67)
    --[[
      name: shot
      line: 211
      upvalues:
        v9 (ref, index: 1)
    ]]
    local v68 = v9
    if not v68 then
        return
    end

    local v69 = 0.45 < a67
    local dof = a66 and a66.dof

    if dof and v69 then
        v68.dof.FocusDistance = math.max(0, (tonumber(dof.focus) or 20))
        v68.dof.InFocusRadius = math.max(0, (tonumber(dof.radius) or 10))

        if not v68.dof.Enabled then
            v68.dof.Enabled = true
        end
    elseif v68.dof.Enabled then
        v68.dof.Enabled = false
    end

    local v71 = if a66 and v69 then tonumber(a66.blur) or 0 else 0

    if not (0.5 < v71) then
        if v68.blur.Enabled then
            v68.blur.Enabled = false
        end
    else
        v68.blur.Size = math.min(v71, 24)

        if not v68.blur.Enabled then
            v68.blur.Enabled = true
        end
    end
end

function v5.Close()
    --[[
      name: Close
      line: 238
      upvalues:
        v9 (ref,  index: 1)
        setSwapped (copy, index: 2)
        lighting (copy, index: 3)
    ]]
    local swapped = v9
    if not swapped then
        return
    end

    v9 = nil
    pcall(setSwapped, swapped, false)

    for _, our in swapped.ours do
        pcall(
            function()
                --[[
                  line: 246
                  upvalues:
                    our (copy, index: 1)
                ]]
                our:Destroy()
            end
        )
    end

    pcall(
        function()
            --[[
              line: 250
              upvalues:
                swapped (copy, index: 1)
            ]]
            swapped.dof:Destroy()
            swapped.blur:Destroy()
        end
    )

    for v75, v76 in swapped.from do
        pcall(
            function()
                --[[
                  line: 255
                  upvalues:
                    lighting (copy, index: 1)
                    v75 (copy, index: 2)
                    v76 (copy, index: 3)
                ]]
                lighting[v75] = v76
            end
        )
    end
end

return v5