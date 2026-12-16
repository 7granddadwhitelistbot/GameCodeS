local parent = script.Parent.Parent
local Ease = require(parent:WaitForChild("Ease"))
local childName = "Actors"
local child = require(parent:WaitForChild(childName))
local childName2 = "Stage"
local child2 = require(parent:WaitForChild(childName2))
local childName3 = "Titles"
local child3 = require(parent:WaitForChild(childName3))
local cue = Ease.CUE
local seg = Ease.seg
local easeLerp = Ease.lerp
local outExpo = Ease.outExpo
local outCubic = Ease.outCubic
local outQuad = Ease.outQuad
local inOutQuad = Ease.inOutQuad
local smooth = Ease.smooth
local hash = Ease.hash
local slam = Ease.slam
local duo2 = cue.duo
local duoLine = cue.duoLine
local duoPump = cue.duoPump
local kick = cue.kick
local v23 = kick + 0.16
local ranked = cue.ranked
local color = Color3.fromRGB(90, 206, 192)
local color2 = Color3.fromRGB(226, 236, 237)
local color3 = Color3.fromRGB(80, 150, 237)
local color32 = Color3.fromRGB(237, 84, 84)
local color33 = Color3.fromRGB(206, 216, 230)
local color34 = Color3.fromRGB(236, 190, 110)
local color35 = Color3.fromRGB(78, 62, 50)
local color36 = Color3.fromRGB(62, 74, 98)
local v33 = {folder = nil, friend = nil, scythe = nil, musket = nil, kicker = nil, title = nil, line = nil, lane = CFrame.new(), flashes = {}, chunks = {}}

local function loc(a35, a36)
    --[[
      name: loc
      line: 63
    ]]
    local success, result = pcall(
        function()
            --[[
              line: 64
              upvalues:
                a35 (copy, index: 1)
                a36 (copy, index: 2)
            ]]
            return a35.ctx.Loc.T(a36)
        end
    )

    if success and type(result) == "string" then
        return result
    end

    return a36
end

local function word(a40, a41, a42, a43, a44)
    --[[
      name: word
      line: 70
    ]]
    if a40 then
        a40.set(a41, a42, a43, a44)
    end
end

local function enter(a46, a47)
    --[[
      name: enter
      line: 77
      upvalues:
        seg (copy, index: 1)
        outCubic (copy, index: 2)
        easeLerp (copy, index: 3)
    ]]
    local v48 = seg(a46, a47, 0.12)
    return outCubic(v48), easeLerp(1.3, 1, outCubic(v48))
end

local function part(parent: Folder, name: string, size: Vector3, color: Color3, material: Enum.Material?)
    --[[
      name: part
      line: 82
    ]]
    local part = Instance.new("Part")
    part.Name = name
    part.Anchored = true
    part.CanCollide = false
    part.CanQuery = false
    part.CanTouch = false
    part.CastShadow = false
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    part.Material = material or Enum.Material.SmoothPlastic
    part.Color = color
    part.Size = size
    part.Parent = parent
    return part
end

local function backGlow(folder: Folder, cFrame, imageColor3: Color3)
    --[[
      name: backGlow
      line: 100
      upvalues:
        part (copy, index: 1)
    ]]
    local parent = part(folder, "GlowAnchor", Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224), imageColor3)
    parent.Transparency = 1
    parent.CFrame = cFrame

    local backGlow = Instance.new("BillboardGui")
    backGlow.Name = "BackGlow"
    backGlow.Size = UDim2.fromScale(34, 16)
    backGlow.LightInfluence = 0
    backGlow.AlwaysOnTop = false
    backGlow.MaxDistance = 400
    backGlow.Parent = parent

    local imageLabel = Instance.new("ImageLabel")
    imageLabel.BackgroundTransparency = 1
    imageLabel.Size = UDim2.fromScale(1, 1)
    imageLabel.Image = "rbxassetid://97800992243662"
    imageLabel.ImageColor3 = imageColor3
    imageLabel.ImageTransparency = 0.55
    imageLabel.Parent = backGlow
end

local function feetAt(x: number, z: number, a66)
    --[[
      name: feetAt
      line: 120
      upvalues:
        v33 (copy, index: 1)
    ]]
    local v67 = v33.lane * CFrame.new(x, 0, z)

    if a66 then
        return v67
    end

    return v67 * CFrame.Angles(0, math.pi, 0)
end

local function muzzleOf(a69)
    --[[
      name: muzzleOf
      line: 126
    ]]
    local lookVector = a69.root.CFrame.LookVector

    if const weapon = a69.weapon then
        local success, boundingBox, v74 = pcall(
            function()
                --[[
                  line: 130
                  upvalues:
                    weapon (copy, index: 1)
                ]]
                return weapon:GetBoundingBox()
            end
        )

        if success and boundingBox then
            return boundingBox.Position + (lookVector * (math.max(v74.X, v74.Y, v74.Z) * 0.5)), lookVector
        end
    end

    return (a69.root.CFrame * CFrame.new(0.7, 0.9, -3.2)).Position, lookVector
end

local function newFlash(folder: Folder)
    --[[
      name: newFlash
      line: 140
      upvalues:
        part (copy, index: 1)
        color34 (copy, index: 2)
    ]]
    local v77 = {}
    local part2 = part(folder, "Flash" .. 1, Vector3.new(0.07999999821186066, 0.4000000059604645, 2), color34)
    part2.Transparency = 1
    v77[1] = part2
    local part3 = part(folder, "Flash" .. 2, Vector3.new(0.07999999821186066, 0.4000000059604645, 2), color34)
    part3.Transparency = 1
    v77[2] = part3
    local part4 = part(folder, "Flash" .. 3, Vector3.new(0.07999999821186066, 0.4000000059604645, 2), color34)
    part4.Transparency = 1
    v77[3] = part4

    return v77
end

local function drawFlash(flash, a83, a84)
    --[[
      name: drawFlash
      line: 151
      upvalues:
        kick (copy, index: 1)
        muzzleOf (copy, index: 2)
        easeLerp (copy, index: 3)
        outExpo (copy, index: 4)
        seg (copy, index: 5)
        hash (copy, index: 6)
    ]]
    if a83 ~= nil and kick <= a84 and (a84 < kick + 0.1) and a83 then
        local v85, v86 = muzzleOf(a83)
        local cframe = CFrame.lookAt(v85, v85 + v86)
        local interpolatedValue = easeLerp(0.5, 1.2, outExpo(seg(a84, kick, 0.04)))
        local v89 = seg(a84, kick + 0.02, 0.08)

        for v90, v91 in flash do
            local z = (1.6 + (0.8 * hash(v90, 3))) * interpolatedValue
            v91.Size = Vector3.new(0.08, 0.38 * interpolatedValue, z)
            v91.CFrame = (cframe * CFrame.Angles(0, 0, (((v90 * math.pi) * 2) / 3) + 0.4)) * CFrame.Angles(0.13962634015954636, 0, 0) * CFrame.new(0, 0, -z / 2)
            v91.Transparency = easeLerp(0.15, 1, v89)
        end

        return
    end

    for _, v94 in flash do
        v94.Transparency = 1
    end
end

local v95 = {
    name = "Duo",
    from = duo2,
    to = ranked,
    preload = {"katana_rime", "blunderbuss_glacier"},
    build = (function(a96)
        --[[
          name: build
          line: 178
          upvalues:
            v33 (copy, index: 1)
            child2 (copy, index: 2)
            part (copy, index: 3)
            color36 (copy, index: 4)
            hash (copy, index: 5)
            color35 (copy, index: 6)
            color33 (copy, index: 7)
            backGlow (copy, index: 8)
            color32 (copy, index: 9)
            color3 (copy, index: 10)
            child (copy, index: 11)
            newFlash (copy, index: 12)
            child3 (copy, index: 13)
            color2 (copy, index: 14)
            color (copy, index: 15)
            duo2 (copy, index: 16)
            kick (copy, index: 17)
        ]]
        local result
        local result2
        local duo = Instance.new("Folder")
        duo.Name = "Duo"
        v33.folder = duo
        v33.lane = child2.Spot(a96, "Duo", CFrame.new(170, 0, 0))
        v33.flashes = {}
        v33.chunks = {}
        part(duo, "CentreLine", Vector3.new(12, 0.03999999910593033, 0.4000000059604645), color36).CFrame = v33.lane * CFrame.new(0, 0.12, 0)

        for index = -1, 1, 2 do
            for v101, z in {-15, -5, 5, 15} do
                local y = 1.6 + 0.8 * hash(v101, index + 5)
                local part2 = part(duo, "Post", Vector3.new(0.9, y, 0.9), color35, Enum.Material.Wood)
                part2.CFrame = v33.lane * CFrame.new(index * 8.5, y / 2, z) * CFrame.Angles(0, (hash(v101, index) - 0.5) * 0.5, 0)
                part(duo, "Cap", Vector3.new(1.100000023841858, 0.30000001192092896, 1.100000023841858), color33, Enum.Material.Snow).CFrame = part2.CFrame * CFrame.new(0, (y / 2) + 0.12, 0)
            end
        end

        backGlow(duo, v33.lane * CFrame.new(0, 3.2, -27), color32)
        backGlow(duo, v33.lane * CFrame.new(0, 3.2, 29), color3)

        local function sil(a106: number, color3: Color3, a108: string, x: number, z: number, a111: boolean)
            --[[
              name: sil
              line: 204
              upvalues:
                child (copy, index: 1)
                a96 (copy, index: 2)
                duo (copy, index: 3)
                v33 (copy, index: 4)
            ]]
            local success, result = pcall(child.Silhouette, a96, a106, color3)

            if not success or not result then
                return nil
            end

            local v114
            result.model.Parent = duo
            pcall(child.Arm, result, a108, nil)
            local place = child.Place
            local v116 = v33.lane * CFrame.new(x, 0, z)

            if a111 then
                v114 = v116
            else
                v114 = v116 * CFrame.Angles(0, math.pi, 0)
            end

            pcall(place, result, v114)
            pcall(child.Visible, result, true)

            return result
        end

        v33.friend = sil(21, color3, "blunderbuss", -2.6, 18, true)
        v33.scythe = sil(22, color32, "scythe", 2.6, -18, false)
        v33.musket = sil(23, color32, "musket", -2.6, -18, false)

        if v33.musket then
            for _, descendant in v33.musket.model:GetDescendants() do
                if descendant:IsA("Light") then
                    descendant:Destroy()
                end
            end
        end

        if v33.friend then
            pcall(child.Arm, v33.friend, "blunderbuss", "blunderbuss_glacier")
        end

        v33.flashes = {newFlash(duo), (newFlash(duo))}

        for chunkKey = 1, math.floor((math.clamp(a96.quality or 1, 0.4, 1) * 22) + 0.5) do
            local v120 = 0.3 + 0.35 * hash(chunkKey, 11)
            local part3 = part(duo, "Chunk", Vector3.new(v120, v120, v120), color33, Enum.Material.Snow)
            part3.Transparency = 1
            v33.chunks[chunkKey] = part3
        end

        local word = child3.word
        local v123 = "NEW MODE"
        local success, result3 = pcall(
            function()
                --[[
                  line: 64
                  upvalues:
                    a96 (copy, index: 1)
                    v123 (copy, index: 2)
                ]]
                return a96.ctx.Loc.T(v123)
            end
        )

        if not success or type(result3) ~= "string" then
            result = "NEW MODE"
        else
            result = result3
        end

        v33.kicker = word("DuoKicker", result, {font = "Heavy", tracking = 0.16, size = child3.KICK, color = color2})
        v33.title = child3.word("DuoTitle", "2V2", {size = 220, font = "Display", tracking = 0.04, color = color})
        local word2 = child3.word
        local v127 = "BRING A FRIEND"
        local success2, result4 = pcall(
            function()
                --[[
                  line: 64
                  upvalues:
                    a96 (copy, index: 1)
                    v127 (copy, index: 2)
                ]]
                return a96.ctx.Loc.T(v127)
            end
        )

        if not success2 or type(result4) ~= "string" then
            result2 = "BRING A FRIEND"
        else
            result2 = result4
        end

        v33.line = word2("DuoLine", result2, {font = "Display", tracking = 0.08, size = child3.LINE, color = color2})
        a96.shake(0.5, duo2)
        a96.shake(0.7, kick)
        a96.shake(0.25, 10.06)
        a96.shake(0.35, 10.2)
        a96.shake(0.45, 10.32)
    end),
    show = (function(a130, a131)
        --[[
          name: show
          line: 254
          upvalues:
            v33 (copy, index: 1)
            child (copy, index: 2)
            child3 (copy, index: 3)
        ]]
        if v33.folder then
            v33.folder.Parent = if a131 then a130.root else nil
        end

        for _, v133 in {v33.friend, v33.scythe, v33.musket} do
            pcall(child.Visible, v133, a131)
        end

        if a131 and a130.me then
            pcall(child.Visible, a130.me, true)
        end

        if not a131 then
            local kicker = v33.kicker
            local udim2 = UDim2.fromScale(0.5, child3.KICK_Y)

            if kicker then
                kicker.set(0, udim2, 1, 1)
            end

            local title = v33.title
            local udim22 = UDim2.fromScale(0.5, 0.42)

            if title then
                title.set(0, udim22, 1, 1)
            end

            local line = v33.line
            local udim23 = UDim2.fromScale(0.5, child3.LINE_Y)

            if line then
                line.set(0, udim23, 1, 1)
            end
        end
    end)
}

local function camera(a141, z3)
    --[[
      name: camera
      line: 273
      upvalues:
        duoPump (copy, index: 1)
        easeLerp (copy, index: 2)
        outQuad (copy, index: 3)
        seg (copy, index: 4)
        duo2 (copy, index: 5)
        inOutQuad (copy, index: 6)
        smooth (copy, index: 7)
        kick (copy, index: 8)
        ranked (copy, index: 9)
        v33 (copy, index: 10)
    ]]
    local z
    local rotationY = 0
    local y = 4.6
    local y2 = 3.2
    local z2 = -18
    local v148 = 50
    local v149 = 0

    if a141 < duoPump then
        z = easeLerp(28, 26.5, outQuad(seg(a141, duo2, duoPump - duo2)))
    elseif a141 < duoPump + 0.16 then
        local v150 = seg(a141, duoPump, 0.16)
        rotationY = math.pi * inOutQuad(v150)
        z = 26.5
        v148 = if v150 < 0.5 then easeLerp(50, 72, smooth(v150 * 2)) else easeLerp(72, 45, smooth((v150 * 2) - 1))
        v149 = math.sin(math.pi * v150) * 20
    else
        rotationY = math.pi
        local v151 = 45
        local v152 = kick - 0.12
        local v153 = seg(a141, v152, ranked - v152)
        local v154 = (v153 * v153) * v153 * ((v153 * ((v153 * 6) - 15)) + 10)
        z = easeLerp(26.5, 25.6, seg(a141, duoPump + 0.16, (v152 - duoPump) - 0.16)) - 16.1 * v154
        y = easeLerp(4.6, 3.4, v154)

        if kick <= a141 then
            local v155 = seg(a141, kick, 0.5)
            v151 = 45 + math.sin(math.pi * math.min(1, v155 * 2)) * 3 * (1 - v155)
        end

        z2 = -z3
        v148 = v151
    end

    local cframe = CFrame.Angles(0, rotationY, 0)
    local vector3 = cframe * Vector3.new(0, y, z)
    local vector32 = cframe * Vector3.new(0, y2, z2)

    return v33.lane * CFrame.lookAt(vector3, vector32), v148, v149
end

function v95.render(a159, a160, a161)
    --[[
      name: render
      line: 307
      upvalues:
        duoPump (copy, index: 1)
        kick (copy, index: 2)
        v23 (copy, index: 3)
        outExpo (copy, index: 4)
        seg (copy, index: 5)
        duo2 (copy, index: 6)
        child (copy, index: 7)
        v33 (copy, index: 8)
        drawFlash (copy, index: 9)
        hash (copy, index: 10)
        outCubic (copy, index: 11)
        easeLerp (copy, index: 12)
        child3 (copy, index: 13)
        slam (copy, index: 14)
        duoLine (copy, index: 15)
        camera (copy, index: 16)
    ]]
    a159.sound("UI/Whoosh", duoPump - 0.03)
    a159.sound("Musket_Fire", kick)
    a159.sound("Blunderbuss_Fire", kick + 0.03)
    a159.sound("Katana_Parry", v23)
    local v162 = outExpo(seg(a160, kick, 0.32))
    local v163 = seg(a160, duo2, kick - duo2)
    local v164 = (v163 * v163 * (3 - (2 * v163))) * 0.35 + v163 * 0.65
    local z = 18 - (8 * v164) - 6 * v162
    local z2 = 18 - (4 * v164) - 0 * v162
    local v167 = (a160 - duo2) * 1.15

    if const me = a159.me then
        child.Place(me, v33.lane * CFrame.new(2.6, 0, z))
        child.Arm(me, "katana", "katana_rime")

        if a160 < kick then
            child.Layer(me, {{"walk", v167}, {"Katana_Hold", a160}})
        else
            child.Pose(me, "Katana_Slash1", (math.clamp((a160 - kick) + 0.05, 0, 0.8)))
        end
    end

    local friend = v33.friend
    if friend then
        child.Place(friend, v33.lane * CFrame.new(-2.6, 0, z2))

        if a160 < kick then
            child.Layer(friend, {{"walk", v167 + 0.3}, {"Crossbow_Aim", a160 + 0.7}})
        else
            child.Pose(friend, "Crossbow_Fire", a160 - kick)
        end
    end

    if const scythe = v33.scythe then
        local place = child.Place
        local z3 = -z
        place(scythe, v33.lane * CFrame.new(2.6, 0, z3) * CFrame.Angles(0, math.pi, 0))

        if a160 < kick then
            child.Layer(scythe, {{"walk", v167 + 0.5}, {"Scythe_Hold", a160 + 1.1}})
        else
            child.Pose(scythe, "Scythe_Sweep1", (math.clamp((a160 - kick) + 0.05, 0, 0.8)))
        end
    end

    local musket = v33.musket
    if musket then
        local place = child.Place
        local z4 = -z2
        place(musket, v33.lane * CFrame.new(-2.6, 0, z4) * CFrame.Angles(0, math.pi, 0))

        if a160 < kick + 0.03 then
            child.Layer(musket, {{"walk", v167 + 0.8}, {"Crossbow_Aim", a160 + 1.6}})
        else
            child.Pose(musket, "Crossbow_Fire", (a160 - kick) - 0.03)
        end
    end

    drawFlash(v33.flashes[1], friend, a160)
    drawFlash(v33.flashes[2], musket, a160)
    local v176 = a160 - v23
    local v177 = v33.lane * CFrame.new(2.6, 0.2, 0)

    for v178, chunk in v33.chunks do
        local v180 = ((v178 / #v33.chunks) * math.pi) * 2 + hash(v178, 1) * 0.4
        local v181 = 7 + 7 * hash(v178, 2)
        local v182 = (6 + (8 * hash(v178, 4))) * v176 - (v176 * 20) * v176

        if not (0 <= v176) or not (v176 < 1) or not (-0.2 < v182) then
            chunk.Transparency = 1
        else
            chunk.Transparency = 0
            chunk.CFrame = v177 * CFrame.new((math.cos(v180) * v181) * v176, math.max(v182, 0.15), ((math.sin(v180) * v181) * v176) * 0.7) * CFrame.Angles(v176 * (4 + (6 * hash(v178, 5))), v176 * 5, v176 * 3)
        end
    end

    local v183 = seg(a160, duo2, 0.12)
    local v184 = outCubic(v183)
    local interpolatedValue = easeLerp(1.3, 1, outCubic(v183))
    local kicker = v33.kicker
    local udim2 = UDim2.fromScale(0.5, child3.KICK_Y)

    if kicker then
        kicker.set(v184, udim2, 1, interpolatedValue)
    end

    local v188 = 0.06 * (1 - seg(a160, kick, 0.2))
    local v189 = not (kick <= a160) and 0 or 1
    local v190 = 1 + v188 * v189
    local title = v33.title
    local udim22 = UDim2.fromScale(0.5, 0.42)
    local v193 = slam(a160, duo2, 1.6, 0.26) * v190

    if title then
        title.set(v184, udim22, v193, interpolatedValue)
    end

    local v194 = seg(a160, duoLine, 0.12)
    local v195 = outCubic(v194)
    local interpolatedValue2 = easeLerp(1.3, 1, outCubic(v194))
    local line = v33.line
    local fov = UDim2.fromScale(0.5, child3.LINE_Y)

    if line then
        line.set(v195, fov, 1, interpolatedValue2)
    end

    local cf, v200
    cf, fov, v200 = camera(a160, z)
    local v201 = {cf = cf, fov = fov, blur = if 0.05 < v200 then v200 else nil}
    return v201
end

function v95.cleanup(a202)
    --[[
      name: cleanup
      line: 393
      upvalues:
        v33 (copy, index: 1)
    ]]
    if v33.folder then
        v33.folder:Destroy()
    end

    v33.folder = nil
    v33.friend = nil
    v33.scythe = nil
    v33.musket = nil
    v33.flashes, v33.chunks = {}, {}
end

return v95