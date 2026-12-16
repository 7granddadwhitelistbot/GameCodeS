local v1

local function cap(a3)
    --[[
      name: cap
      line: 50
    ]]
    return Color3.new(math.min(a3.R, 0.93), math.min(a3.G, 0.93), (math.min(a3.B, 0.93)))
end

local httpService = game:GetService("HttpService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local shared = replicatedStorage:WaitForChild("Shared")
local parent = script.Parent.Parent
local Actors = require(parent:WaitForChild("Actors"))
local Stage = require(parent:WaitForChild("Stage"))
local Titles = require(parent:WaitForChild("Titles"))
local childName = "SkinFxKit"
local child = require(shared:WaitForChild(childName))
local v13 = nil

if const fx = parent:FindFirstChild("Fx") then
    local success, result = pcall(require, fx)

    if success then
        if type(result) ~= "table" then
            v1 = v13
        else
            v1 = result.after
        end
    else
        v1 = v13
    end
else
    v1 = v13
end

local color3 = Color3.fromRGB(255, 202, 84)
local color = Color3.new(math.min(color3.R, 0.93), math.min(color3.G, 0.93), (math.min(color3.B, 0.93)))
local color32 = Color3.fromRGB(206, 226, 246)
local color2 = Color3.new(math.min(color32.R, 0.93), math.min(color32.G, 0.93), (math.min(color32.B, 0.93)))
local color33 = Color3.fromRGB(240, 84, 84)
local color34 = Color3.new(math.min(color33.R, 0.93), math.min(color33.G, 0.93), (math.min(color33.B, 0.93)))
local color35 = Color3.fromRGB(255, 206, 128)
local color36 = Color3.new(math.min(color35.R, 0.93), math.min(color35.G, 0.93), (math.min(color35.B, 0.93)))
local color37 = Color3.fromRGB(255, 236, 190)
local color38 = Color3.new(math.min(color37.R, 0.93), math.min(color37.G, 0.93), (math.min(color37.B, 0.93)))
local color39 = Color3.fromRGB(150, 160, 182)

local function clamp01(a29)
    --[[
      name: clamp01
      line: 63
    ]]
    if a29 < 0 then
        return 0
    end

    if 1 < a29 then
        return 1
    end

    return a29
end

local function seg(a31, a32, a33)
    --[[
      name: seg
      line: 66
    ]]
    local v34 = (a31 - a32) / a33

    if v34 < 0 then
        return 0
    end

    if 1 < v34 then
        return 1
    end

    return v34
end

local function lerp(a36, a37, a38)
    --[[
      name: lerp
      line: 69
    ]]
    return a36 + ((a37 - a36) * a38)
end

local function smooth(a40)
    --[[
      name: smooth
      line: 72
    ]]
    return a40 * a40 * (3 - (a40 * 2))
end

local function outCubic(a42)
    --[[
      name: outCubic
      line: 75
    ]]
    return 1 - ((1 - a42) ^ 3)
end

local function outQuint(a44)
    --[[
      name: outQuint
      line: 78
    ]]
    return 1 - ((1 - a44) ^ 5)
end

local result = nil
local ragdoll = nil

local function ragdollRecord()
    --[[
      name: ragdollRecord
      line: 85
      upvalues:
        Stage (copy, index: 1)
        ragdoll (ref,  index: 2)
        httpService (copy, index: 3)
        result (ref,  index: 4)
    ]]
    local v48 = Stage.Kit()
    local ragdoll2 = v48 and v48:FindFirstChild("Ragdoll")

    if not ragdoll2 or not ragdoll2:IsA("StringValue") then
        return nil
    end

    if ragdoll ~= ragdoll2 then
        ragdoll = ragdoll2
        local success, result2 = pcall(
            function()
                --[[
                  line: 93
                  upvalues:
                    httpService (copy, index: 1)
                    ragdoll2 (copy, index: 2)
                ]]
                return httpService:JSONDecode(ragdoll2.Value)
            end
        )

        if success then
            result = result2
        else
            result = nil
        end
    end

    return result
end

local function slowAt(a53)
    --[[
      name: slowAt
      line: 102
    ]]
    if a53 < 5.07 then
        return 1
    end

    if a53 < 5.2 then
        local v54
        local v55 = (a53 - 5.07) / 0.1299999999999999

        if not (v55 < 0) then
            v54 = 1 < v55 and 1 or v55
        else
            v54 = 0
        end

        return ((v54 * v54 * (3 - (v54 * 2))) * -0.7) + 1
    end

    local v56

    if a53 < 5.72 then
        return 0.3
    end

    local v57 = (a53 - 5.72) / 0.28

    if not (v57 < 0) then
        v56 = 1 < v57 and 1 or v57
    else
        v56 = 0
    end

    return ((v56 * v56 * (3 - (v56 * 2))) * 0.7) + 0.3
end

local v58 = {folder = nil, rival = nil, corpse = nil, rivalAt = Vector3.new(0, 0, 0), glow = nil, glowImg = nil, light = nil, kicker = nil, name = nil, feetMe = CFrame.new(), feetRival = CFrame.new(), wedges = {}}

local function word(a60, a61, a62, a63, a64)
    --[[
      name: word
      line: 143
    ]]
    if a60 then
        a60.set(a61, a62, a63, a64)
    end
end

local function enter(a66, a67)
    --[[
      name: enter
      line: 150
    ]]
    local v68
    local v69 = (a66 - a67) / 0.12

    if not (v69 < 0) then
        v68 = 1 < v69 and 1 or v69
    else
        v68 = 0
    end

    return 1 - ((function(...) return (...) ^ 3 end)(((1 - v68)))), ((1 - ((function(...) return (...) ^ 3 end)(((1 - v68))))) * -0.30000000000000004) + 1.3
end

local function fxFolder(a71)
    --[[
      name: fxFolder
      line: 157
      upvalues:
        v58 (copy, index: 1)
    ]]
    local v72 = v58.fxf

    if not v72 or not v72:IsDescendantOf(a71.fx) then
        v72 = Instance.new("Folder")
        v72.Name = "PassFx"
        v72.Parent = a71.fx
        v58.fxf = v72
    end

    return v72
end

local function stage(a74)
    --[[
      name: stage
      line: 168
      upvalues:
        v58 (copy, index: 1)
        v1 (ref,  index: 2)
    ]]
    local v75 = {size = 1, keep = true}
    local v76 = v58.fxf

    if not v76 or not v76:IsDescendantOf(a74.fx) then
        v76 = Instance.new("Folder")
        v76.Name = "PassFx"
        v76.Parent = a74.fx
        v58.fxf = v76
    end

    v75.parent = v76
    v75.scale = a74.quality or 1
    v75.after = v1

    return v75
end

local function loc(a78, a79)
    --[[
      name: loc
      line: 178
    ]]
    local success, result = pcall(
        function()
            --[[
              line: 179
              upvalues:
                a78 (copy, index: 1)
                a79 (copy, index: 2)
            ]]
            return a78.ctx.Loc.T(a79)
        end
    )

    if success and type(result) == "string" then
        return result
    end

    return a79
end

local function muzzleOf(me, feetMe)
    --[[
      name: muzzleOf
      line: 186
    ]]
    if const weapon = me and me.weapon then
        local v86 = weapon:FindFirstChild("Muzzle", true) or weapon:FindFirstChild("Tip", true)

        if v86 and v86:IsA("Attachment") then
            return v86.WorldPosition
        end
    end

    return (feetMe * CFrame.new(0.9, 4.5, -3)).Position
end

local function part(name: string, parent: Instance?)
    --[[
      name: part
      line: 197
      upvalues:
        color36 (copy, index: 1)
    ]]
    local wedgePart = Instance.new("WedgePart")
    wedgePart.Name = name
    wedgePart.Anchored = true
    wedgePart.CanCollide = false
    wedgePart.CanQuery = false
    wedgePart.CanTouch = false
    wedgePart.CastShadow = false
    wedgePart.Material = Enum.Material.SmoothPlastic
    wedgePart.Color = color36
    wedgePart.Transparency = 1
    wedgePart.Size = Vector3.new(0.05000000074505806, 0.30000001192092896, 1)
    wedgePart.Parent = parent
    return wedgePart
end

local v91 = {
    name = "Pass",
    from = 3.837,
    to = 6.026,
    preload = {"katana_rime", "blunderbuss_glacier", "musket_winter_wolf", "rbxassetid://85124883019399", "rbxassetid://102595397968095"},
    build = (function(a92)
        --[[
          name: build
          line: 220
          upvalues:
            v58 (copy, index: 1)
            Stage (copy, index: 2)
            Actors (copy, index: 3)
            color34 (copy, index: 4)
            color36 (copy, index: 5)
            Titles (copy, index: 6)
            color (copy, index: 7)
            color2 (copy, index: 8)
            muzzleOf (copy, index: 9)
            child (copy, index: 10)
            v1 (ref,  index: 11)
            color39 (copy, index: 12)
            shared (copy, index: 13)
        ]]
        local result
        local pass = Instance.new("Folder")
        pass.Name = "Pass"
        v58.folder = pass
        local v95 = Stage.Spot(a92, "Pass", CFrame.new())
        v58.feetMe = v95 * CFrame.new(0, 0, 4)
        v58.feetRival = v95 * CFrame.new(0, 0, -26) * CFrame.Angles(0, math.pi, 0)
        local rival = Actors.Silhouette(a92, 7, color34)
        v58.rival = rival
        pcall(Actors.Arm, rival, "scythe", nil)
        Actors.Place(rival, v58.feetRival)
        v58.rivalAt = rival.root.Position
        Actors.Visible(rival, false)
        v58.wedges = {}
        local wedges = v58.wedges
        local name = "Flash" .. 1
        local wedgePart = Instance.new("WedgePart")
        wedgePart.Name = name
        wedgePart.Anchored = true
        wedgePart.CanCollide = false
        wedgePart.CanQuery = false
        wedgePart.CanTouch = false
        wedgePart.CastShadow = false
        wedgePart.Material = Enum.Material.SmoothPlastic
        wedgePart.Color = color36
        wedgePart.Transparency = 1
        wedgePart.Size = Vector3.new(0.05000000074505806, 0.30000001192092896, 1)
        wedgePart.Parent = pass
        table.insert(wedges, wedgePart)
        local wedges2 = v58.wedges
        local name2 = "Flash" .. 2
        local wedgePart2 = Instance.new("WedgePart")
        wedgePart2.Name = name2
        wedgePart2.Anchored = true
        wedgePart2.CanCollide = false
        wedgePart2.CanQuery = false
        wedgePart2.CanTouch = false
        wedgePart2.CastShadow = false
        wedgePart2.Material = Enum.Material.SmoothPlastic
        wedgePart2.Color = color36
        wedgePart2.Transparency = 1
        wedgePart2.Size = Vector3.new(0.05000000074505806, 0.30000001192092896, 1)
        wedgePart2.Parent = pass
        table.insert(wedges2, wedgePart2)
        local wedges3 = v58.wedges
        local name3 = "Flash" .. 3
        local wedgePart3 = Instance.new("WedgePart")
        wedgePart3.Name = name3
        wedgePart3.Anchored = true
        wedgePart3.CanCollide = false
        wedgePart3.CanQuery = false
        wedgePart3.CanTouch = false
        wedgePart3.CastShadow = false
        wedgePart3.Material = Enum.Material.SmoothPlastic
        wedgePart3.Color = color36
        wedgePart3.Transparency = 1
        wedgePart3.Size = Vector3.new(0.05000000074505806, 0.30000001192092896, 1)
        wedgePart3.Parent = pass
        table.insert(wedges3, wedgePart3)
        local flashGlow = Instance.new("Part")
        flashGlow.Name = "FlashGlow"
        flashGlow.Anchored = true
        flashGlow.CanCollide = false
        flashGlow.CanQuery = false
        flashGlow.CanTouch = false
        flashGlow.CastShadow = false
        flashGlow.Transparency = 1
        flashGlow.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224)
        flashGlow.Parent = pass

        local glow = Instance.new("BillboardGui")
        glow.Name = "Glow"
        glow.Size = UDim2.fromScale(2.4, 2.4)
        glow.LightInfluence = 0
        glow.AlwaysOnTop = false
        glow.Enabled = false
        glow.Adornee = flashGlow
        glow.Parent = flashGlow

        local glowImg = Instance.new("ImageLabel")
        glowImg.BackgroundTransparency = 1
        glowImg.Size = UDim2.fromScale(1, 1)
        glowImg.Image = "rbxassetid://102595397968095"
        glowImg.ImageColor3 = color36
        glowImg.ImageTransparency = 1
        glowImg.Parent = glow
        v58.glow = glow
        v58.glowImg = glowImg
        local light = Instance.new("PointLight")
        light.Color = color36
        light.Range = 10
        light.Brightness = 0
        light.Shadows = false
        light.Enabled = false
        light.Parent = flashGlow
        v58.light = light
        local word = Titles.word
        local v111 = "SEASON PASS"
        local success, result2 = pcall(
            function()
                --[[
                  line: 179
                  upvalues:
                    a92 (copy, index: 1)
                    v111 (copy, index: 2)
                ]]
                return a92.ctx.Loc.T(v111)
            end
        )

        if not success or type(result2) ~= "string" then
            result = "SEASON PASS"
        else
            result = result2
        end

        v58.kicker = word("PassKicker", result, {font = "Heavy", tracking = 0.16, size = Titles.KICK, color = color, anchor = Vector2.new(0.5, 0.5)})
        v58.name = Titles.word("PassName", "WINTER WOLF", {size = 104, font = "Display", tracking = 0.06, color = color2, anchor = Vector2.new(0.5, 0.5)})
        a92.shake(0.7, 4.93)

        v58.cues = function(a114)
            --[[
              line: 288
              upvalues:
                muzzleOf (copy, index: 1)
                v58 (copy, index: 2)
                child (copy, index: 3)
                v1 (ref,  index: 4)
                color39 (copy, index: 5)
                shared (copy, index: 6)
            ]]
            a114.sound("Musket_Fire", 4.93)
            a114.sound("Skin/WinterWolfFrost", 4.99)

            a114.at(
                4.93,
                "pass.smoke",
                function()
                    --[[
                      line: 291
                      upvalues:
                        a114 (copy, index: 1)
                        muzzleOf (copy, index: 2)
                        v58 (copy, index: 3)
                        child (copy, index: 4)
                        v1 (ref,  index: 5)
                        color39 (copy, index: 6)
                    ]]
                    local v115 = muzzleOf(a114.me, v58.feetMe)
                    local v116 = v58.rivalAt - v115
                    local v117 = not (0.01 < v116.Magnitude) and Vector3.new(0, 0, 1) or v116.Unit
                    local emitter = child.emitter
                    local v119 = a114
                    local v120 = {size = 1, keep = true}
                    local v121 = v58.fxf

                    if not v121 or not v121:IsDescendantOf(v119.fx) then
                        v121 = Instance.new("Folder")
                        v121.Name = "PassFx"
                        v121.Parent = v119.fx
                        v58.fxf = v121
                    end

                    v120.parent = v121
                    v120.scale = v119.quality or 1
                    v120.after = v1
                    pcall(
                        emitter,
                        v120,
                        CFrame.lookAt(v115 + (v117 * 0.6), v115 + (v117 * 2)),
                        6,
                        {
                            Texture = "rbxassetid://85124883019399",
                            LightEmission = 0.05,
                            Drag = 4,
                            Acceleration = Vector3.new(0, 1.2000000476837158, 0),
                            Color = child.cseq(color39),
                            Size = child.nseq({0, 0.5, 0.1, 1, 2.4, 0.4}),
                            Transparency = child.nseq({0, 0.45, 0, 0.6, 0.75, 0, 1, 1, 0}),
                            Lifetime = NumberRange.new(0.9, 1.3),
                            Speed = NumberRange.new(5, 9),
                            EmissionDirection = Enum.NormalId.Front,
                            SpreadAngle = Vector2.new(18, 18),
                            Rotation = NumberRange.new(0, 360),
                            RotSpeed = NumberRange.new(-30, 30)
                        }
                    )
                end
            )

            a114.at(
                4.99,
                "pass.kill",
                function()
                    --[[
                      line: 306
                      upvalues:
                        shared (copy, index: 1)
                        v58 (copy, index: 2)
                        child (copy, index: 3)
                        a114 (copy, index: 4)
                        v1 (ref,  index: 5)
                    ]]
                    local instance = shared:FindFirstChild("SkinFxEffects")
                    instance = instance and instance:FindFirstChild("winterWolf")

                    if not instance then
                        return
                    end

                    local success, result = pcall(require, instance)
                    if not success then
                        return
                    end

                    local v125

                    if type(result) ~= "table" then
                        v125 = result
                    else
                        v125 = result.draw
                    end

                    if type(v125) == "function" then
                        local rival = v58.rival
                        local v127 = a114
                        local v128 = {size = 1, keep = true}
                        local v129 = v58.fxf

                        if not v129 or not v129:IsDescendantOf(v127.fx) then
                            v129 = Instance.new("Folder")
                            v129.Name = "PassFx"
                            v129.Parent = v127.fx
                            v58.fxf = v129
                        end

                        v128.parent = v129
                        v128.scale = v127.quality or 1
                        v128.after = v1
                        pcall(v125, child, v128, v58.rivalAt, (rival and rival.model))
                    end
                end
            )
        end
    end),
    show = (function(a130, a131)
        --[[
          name: show
          line: 325
          upvalues:
            v58 (copy, index: 1)
            Actors (copy, index: 2)
            Titles (copy, index: 3)
        ]]
        if not a131 and v58.fxf then
            v58.fxf:Destroy()
            v58.fxf = nil
        end

        if const folder = v58.folder then
            folder.Parent = if a131 then a130.root else nil
        end

        if v58.corpse then
            v58.corpse.model:Destroy()
            v58.corpse = nil
        end

        if v58.rival then
            Actors.Visible(v58.rival, a131)
        end

        if a131 and a130.me then
            Actors.Visible(a130.me, true)
        end

        if not a131 then
            local kicker = v58.kicker
            local udim2 = UDim2.fromScale(0.5, Titles.KICK_Y)

            if kicker then
                kicker.set(0, udim2, 1, 1)
            end

            local name = v58.name
            local udim22 = UDim2.fromScale(0.5, Titles.LINE_Y)

            if name then
                name.set(0, udim22, 1, 1)
            end

            if v58.glow then
                v58.glow.Enabled = false
            end

            if v58.light then
                v58.light.Enabled = false
            end

            for _, wedge in v58.wedges do
                wedge.Transparency = 1
            end
        end
    end)
}

local function renderFlash(a140, a141)
    --[[
      name: renderFlash
      line: 360
      upvalues:
        v58 (copy, index: 1)
        muzzleOf (copy, index: 2)
        color38 (copy, index: 3)
        color36 (copy, index: 4)
    ]]
    local v142 = a141 - 4.93
    local v143 = 0 <= v142 and v142 < 0.11
    local glow = v58.glow
    local glowImg = v58.glowImg
    local light = v58.light

    if not v143 then
        for _, wedge in v58.wedges do
            wedge.Transparency = 1
        end

        if glow then
            glow.Enabled = false
        end

        if light then
            light.Enabled = false
        end

        return
    end

    local v149
    local v150
    local v151 = muzzleOf(a140.me, v58.feetMe)
    local v152 = v58.rivalAt + Vector3.new(0, 1, 0) - v151
    local v153 = not (0.01 < v152.Magnitude) and Vector3.new(0, 0, 1) or v152.Unit
    local v154 = (v142 - 0) / 0.03

    if not (v154 < 0) then
        v149 = 1 < v154 and 1 or v154
    else
        v149 = 0
    end

    local v155 = 1 - (function(...) return (...) ^ 3 end)(((1 - v149)))
    local v156 = (v142 - 0.025) / 0.085

    if not (v156 < 0) then
        v150 = 1 < v156 and 1 or v156
    else
        v150 = 0
    end

    local z = ((v155 * 1.7999999999999998) + 0.5) * (1 - (v150 * 0.3))
    local y = v155 * 0.3 + 0.12
    local cframe = CFrame.lookAt(v151, v151 + v153)

    for v160, wedge in v58.wedges do
        local color
        local cframe2 = CFrame.Angles(0, 0, ((((v160 - 1) * 2) * math.pi) / 3) + 0.35)
        wedge.Size = Vector3.new(0.05, y, z)
        wedge.CFrame = cframe * cframe2 * CFrame.new(0, y / 2, -z / 2)
        wedge.Transparency = (v150 * 0.88) + 0.12

        if v160 == 1 then
            color = color38
        else
            color = color36
        end

        wedge.Color = color
    end

    if glow and glowImg then
        glow.Enabled = true
        glow.Adornee.CFrame = CFrame.new(v151 + (v153 * 0.5))
        glow.Size = UDim2.fromScale((v155 * 2.2) + 1.2, (v155 * 2.2) + 1.2)
        glowImg.ImageTransparency = (v150 * 0.75) + 0.25
    end

    if light then
        light.Enabled = true
        light.Brightness = 1 - v150
    end
end

function v91.render(a164, a165, a166)
    --[[
      name: render
      line: 405
      upvalues:
        v58 (copy, index: 1)
        Actors (copy, index: 2)
        ragdollRecord (copy, index: 3)
        slowAt (copy, index: 4)
        renderFlash (copy, index: 5)
        Titles (copy, index: 6)
    ]]
    local v167

    if v58.cues then
        v58.cues(a164)
    end

    local me = a164.me
    local feetMe = v58.feetMe
    local rival = v58.rival
    local quality = a164.quality or 1

    if rival then
        if not (a165 < 4.99) then
            if not v58.corpse and v58.folder and v58.folder.Parent then
                Actors.Pose(rival, "Scythe_Hold", 5.890000000000001)
                Actors.Place(rival, v58.feetRival)

                if const v172 = ragdollRecord() then
                    v58.corpse = Actors.Corpse(rival, v58.folder, v172)
                end
            end

            if v58.corpse then
                v58.corpse.pose(a165 - 4.99)
            else
                local v173
                Actors.Pose(rival, "fall", a165 - 4.99)
                local tip = Actors.Tip
                local feetRival = v58.feetRival
                local v176 = (a165 - 4.99) / 0.9

                if not (v176 < 0) then
                    v173 = 1 < v176 and 1 or v176
                else
                    v173 = 0
                end

                tip(rival, feetRival, (1 - ((1 - v173) ^ 5)) * 75)
            end
        else
            if v58.corpse then
                v58.corpse.model:Destroy()
                v58.corpse = nil
                Actors.Visible(rival, true)
            end

            Actors.Pose(rival, "Scythe_Hold", a165 + 0.9)
            Actors.Place(rival, v58.feetRival)
        end
    end

    local slowmo = a164.slowmo
    local v178 = not (4.99 <= a165) and 1 or slowAt(a165)
    slowmo(v178)
    renderFlash(a164, a165)
    local v179 = (a165 - 3.837) / 0.12

    if not (v179 < 0) then
        v167 = 1 < v179 and 1 or v179
    else
        v167 = 0
    end

    local v180 = 1 - (function(...) return (...) ^ 3 end)(((1 - v167)))
    local v181 = (1 - ((function(...) return (...) ^ 3 end)(((1 - v167))))) * -0.30000000000000004 + 1.3
    local kicker = v58.kicker
    local udim2 = UDim2.fromScale(0.5, Titles.KICK_Y)

    if kicker then
        kicker.set(v180, udim2, 1, v181)
    end

    if not (4.99 <= a165) then
        local name = v58.name
        local udim22 = UDim2.fromScale(0.5, Titles.LINE_Y)

        if name then
            name.set(0, udim22, 1, 1)
        end
    else
        local v186
        local v187 = (a165 - 4.99) / 0.12

        if not (v187 < 0) then
            v186 = 1 < v187 and 1 or v187
        else
            v186 = 0
        end

        local v188 = 1 - (function(...) return (...) ^ 3 end)(((1 - v186)))
        local v189 = (1 - ((function(...) return (...) ^ 3 end)(((1 - v186))))) * -0.30000000000000004 + 1.3
        local name = v58.name
        local udim23 = UDim2.fromScale(0.5, Titles.LINE_Y)

        if name then
            name.set(v188, udim23, 1, v189)
        end
    end

    local lookVector = feetMe.LookVector

    if a165 < 4.389 then
        local dof

        if me then
            Actors.Place(me, feetMe)
            Actors.Arm(me, "katana", "katana_rime")
            Actors.Pose(me, "Katana_Hold", a165)
        end

        local x = 1.1 - ((a165 - 4.1) * 4) / 0.552
        local position = (feetMe * CFrame.new(x, 2.5, -5.8)).Position
        local v196 = {fov = 45, cf = CFrame.lookAt(position, (position - (lookVector * 10)) + Vector3.new(0, 1.399999976158142, 0))}

        if not (0.4 < quality) then
            dof = nil
        else
            dof = {focus = 5.8, radius = 3}
        end

        v196.dof = dof

        return v196
    end

    if a165 < 4.66 then
        local v197
        local dof

        if me then
            Actors.Place(me, feetMe)
            Actors.Arm(me, "blunderbuss", "blunderbuss_glacier")
            Actors.Pose(me, "Crossbow_Aim", a165)
        end

        local v199 = (a165 - 4.389) / 0.2709999999999999

        if not (v199 < 0) then
            v197 = 1 < v199 and 1 or v199
        else
            v197 = 0
        end

        local v200 = v197 * v197 * (3 - (v197 * 2))
        local position = (feetMe * CFrame.new((v200 * 0.5) + -3.4, (v200 * 0.30000000000000004) + 1.5, (v200 * 0.8999999999999995) + -6.8)).Position
        local position2 = (feetMe * CFrame.new(0.5, 3.6, -0.6)).Position
        local v203 = {fov = 48, cf = CFrame.lookAt(position, position2)}

        if not (0.4 < quality) then
            dof = nil
        else
            dof = {radius = 4, focus = (position2 - position).Magnitude}
        end

        v203.dof = dof

        return v203
    end

    if not (a165 < 4.99) then
        local v204
        local dof

        if me then
            Actors.Place(me, feetMe)
            Actors.Arm(me, "musket", "musket_winter_wolf")
            Actors.Pose(me, "Crossbow_Aim", a165)
        end

        local v206 = (a165 - 4.99) / 1.0359999999999996

        if not (v206 < 0) then
            v204 = 1 < v206 and 1 or v206
        else
            v204 = 0
        end

        local rotationY = math.rad((v204 * 15) + -24)
        local feetRival = v58.feetRival
        local position = (feetRival * CFrame.Angles(0, rotationY, 0) * CFrame.new(0, 3.4, -14.5)).Position
        local position3 = (feetRival * CFrame.new(0, 4.6, 0)).Position
        local v211 = {cf = CFrame.lookAt(position, position3), fov = ((1 - ((function(...) return (...) ^ 3 end)(((1 - v204))))) * -4) + 40}

        if not (0.4 < quality) then
            dof = nil
        else
            dof = {radius = 7, focus = (position3 - position).Magnitude}
        end

        v211.dof = dof

        return v211
    end

    local v212
    local v213
    local v214
    local dof

    if me then
        Actors.Place(me, feetMe)
        Actors.Arm(me, "musket", "musket_winter_wolf")
        Actors.Pose(me, "Crossbow_Aim", a165)
    end

    local v216 = (a165 - 4.66) / 0.33000000000000007

    if not (v216 < 0) then
        v212 = 1 < v216 and 1 or v216
    else
        v212 = 0
    end

    local v217 = v212 * v212 * (3 - (v212 * 2))
    local position = (feetMe * CFrame.new((v217 * -0.19999999999999996) + 1.55, 4.9, (v217 * -0.6000000000000001) + 3.1)).Position
    local v219 = v58.rivalAt + Vector3.new(0, 1, 0)
    local cf = CFrame.lookAt(position, v219)
    local v221 = (a165 - 4.69) / 0.2

    if not (v221 < 0) then
        v213 = 1 < v221 and 1 or v221
    else
        v213 = 0
    end

    local v222 = v213 * v213 * (3 - (v213 * 2))
    local magnitude = (v219 - position).Magnitude

    if not (4.93 <= a165) then
        v214 = 0
    else
        local v224
        local v225
        local v226 = (a165 - 4.93) / 0.25

        if not (v226 < 0) then
            v224 = 1 < v226 and 1 or v226
        else
            v224 = 0
        end

        local v227 = (1 - (1 - ((function(...) return (...) ^ 3 end)(((1 - v224)))))) * 3
        local v228 = (a165 - 4.93) / 0.02

        if not (v228 < 0) then
            v225 = 1 < v228 and 1 or v228
        else
            v225 = 0
        end

        v214 = v227 * (1 - ((function(...) return (...) ^ 3 end)(((1 - v225)))))
    end

    local v229 = {cf = cf, fov = v214 + 40}

    if not (0.4 < quality) then
        dof = nil
    else
        dof = {focus = ((magnitude - 2.6) * v222) + 2.6, radius = (v222 * 4.5) + 1.5}
    end

    v229.dof = dof

    return v229
end

function v91.cleanup(a230)
    --[[
      name: cleanup
      line: 521
      upvalues:
        v58 (copy, index: 1)
    ]]
    if v58.folder then
        v58.folder:Destroy()
        v58.folder = nil
    end

    v58.rival = nil
    v58.corpse = nil
    v58.wedges = {}
    v58.glow = nil
    v58.glowImg = nil
    v58.light = nil
    v58.kicker = nil
    v58.name = nil
end

return v91