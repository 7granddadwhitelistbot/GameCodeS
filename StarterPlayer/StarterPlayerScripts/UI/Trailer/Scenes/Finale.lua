local players = game:GetService("Players")
local parent = script.Parent.Parent
local parent2 = parent.Parent
local TrailerCut = require(parent2:WaitForChild("TrailerCut"))
local Actors = require(parent:WaitForChild("Actors"))
local Titles = require(parent:WaitForChild("Titles"))
local Night = require(script.Parent:WaitForChild("Night"))
local final = TrailerCut.FINAL
local v9 = final + TrailerCut.BEAT
local letters = Night.Letters

local function clamp01(a12: number)
    --[[
      name: clamp01
      line: 29
    ]]
    return (math.clamp(a12, 0, 1))
end

local function seg(a14, a15, a16)
    --[[
      name: seg
      line: 32
    ]]
    return (math.clamp((a14 - a15) / a16, 0, 1))
end

local function lerp(a18, a19, a20)
    --[[
      name: lerp
      line: 35
    ]]
    return a18 + ((a19 - a18) * a20)
end

local function smoother(a22)
    --[[
      name: smoother
      line: 38
    ]]
    return (a22 * a22) * a22 * ((a22 * ((a22 * 6) - 15)) + 10)
end

local function outQuint(a24)
    --[[
      name: outQuint
      line: 41
    ]]
    return 1 - ((1 - a24) ^ 5)
end

local function smooth(a26)
    --[[
      name: smooth
      line: 44
    ]]
    return a26 * a26 * (3 - (a26 * 2))
end

local function yawPitch(a28)
    --[[
      name: yawPitch
      line: 47
    ]]
    return math.atan2(-a28.X, -a28.Z), (math.asin((math.clamp(a28.Y, -1, 1))))
end

local function yawLerp(a30, a31, a32)
    --[[
      name: yawLerp
      line: 50
    ]]
    return a30 + (((((a31 - a30) + math.pi) % math.tau) - math.pi) * a32)
end

local v33 = {line = nil, title = nil, vis = nil, feet = CFrame.new()}

local function feetOf(a35)
    --[[
      name: feetOf
      line: 59
      upvalues:
        players (copy, index: 1)
    ]]
    local character = players.LocalPlayer.Character
    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if not humanoidRootPart or not humanoidRootPart:IsA("BasePart") or not humanoid then
        return a35.lobbyAt
    end

    local v39 = humanoidRootPart.Position - Vector3.new(0, humanoid.HipHeight + (humanoidRootPart.Size.Y / 2), 0)
    local lookVector = humanoidRootPart.CFrame.LookVector
    local vector3 = Vector3.new(lookVector.X, 0, lookVector.Z)

    if not (0.01 < vector3.Magnitude) then
        return (CFrame.new(v39))
    end

    return (CFrame.lookAt(v39, v39 + vector3.Unit))
end

return {
    name = "Finale",
    to = math.huge,
    flat = false,
    from = final,
    preload = {},
    build = (function(a42)
        --[[
          name: build
          line: 80
          upvalues:
            v33 (copy, index: 1)
            feetOf (copy, index: 2)
            letters (copy, index: 3)
            Titles (copy, index: 4)
            final (copy, index: 5)
        ]]
        v33.feet = feetOf(a42)
        v33.title = letters.make(a42, "FinaleTitle", "LONG NIGHT", letters.TITLE_SIZE, letters.TITLE_ICE)
        v33.line = Titles.word("FinaleLine", letters.loc(a42, "SEASON " .. letters.seasonNo() .. " IS LIVE"), {size = 76, font = "Display", tracking = 0.06, color = letters.AURORA:Lerp(letters.TITLE_ICE, 0.55), anchor = Vector2.new(0.5, 0.5)})
        letters.hide(v33.title)
        letters.hideWord(v33.line)
        a42.shake(1, final)
    end),
    show = (function(a43, a44)
        --[[
          name: show
          line: 92
          upvalues:
            v33 (copy, index: 1)
            letters (copy, index: 2)
            Actors (copy, index: 3)
        ]]
        v33.vis = nil

        if not a44 then
            letters.hide(v33.title)
            letters.hideWord(v33.line)

            if a43.me then
                pcall(Actors.Visible, a43.me, true)
            end
        end
    end),
    render = (function(a45, a46, a47)
        --[[
          name: render
          line: 103
          upvalues:
            Actors (copy, index: 1)
            v33 (copy, index: 2)
            letters (copy, index: 3)
            final (copy, index: 4)
            v9 (copy, index: 5)
        ]]
        local clampedValue
        local vector3
        local v50

        if const me = a45.me then
            Actors.Place(me, v33.feet)
            Actors.Arm(me, nil)
            Actors.Pose(me, "idle", a46)

            if v33.vis ~= true then
                v33.vis = true
                Actors.Visible(me, true)
            end
        end

        local v52 = letters.titleY(a45)
        local clampedValue2 = math.clamp((a46 - (final + 0.6)) / 2.5, 0, 1)
        local v54 = (clampedValue2 * clampedValue2 * (3 - (clampedValue2 * 2))) * 0.025 + 1
        letters.draw(v33.title, a46, final + 0.04, 0, v52, v54, 1)
        local clampedValue3 = math.clamp((a46 - v9) / 0.12, 0, 1)
        local v56 = 1 - (1 - math.clamp((a46 - v9) / 0.3, 0, 1)) ^ 5
        local put = letters.put
        local line = v33.line

        if a46 < v9 then
            clampedValue = 0
        else
            clampedValue = clampedValue3
        end

        put(line, clampedValue, 0, ((v52 + (0.5 * letters.TITLE_SIZE)) + 44) + ((v56 * -18) + 18), 1, (v56 * -0.30000000000000004) + 1.3)
        local camStart = a45.camStart
        local lookVector = camStart.LookVector
        local vector32 = Vector3.new(lookVector.X, 0, lookVector.Z)
        local lookVector2 = a45.lobbyAt.LookVector
        local vector33 = Vector3.new(lookVector2.X, 0, lookVector2.Z)

        if not (0.01 < vector33.Magnitude) then
            vector3 = Vector3.new(0, 0, -1)
        else
            vector3 = vector33.Unit
        end

        local vector34 = if 0.05 < vector32.Magnitude then vector32.Unit else vector3
        local v65 = math.atan2(-lookVector.X, -lookVector.Z)
        local v66 = math.asin((math.clamp(lookVector.Y, -1, 1)))
        local v67 = math.atan2(-vector3.X, -vector3.Z)
        local _ = math.asin((math.clamp(vector3.Y, -1, 1)))
        local v69 = camStart.Position + Vector3.new(0, 24, 0) + vector34 * 14
        local v70 = 13.95 - final
        local clampedValue4 = math.clamp((a46 - final) / v70, 0, 1)
        local y = clampedValue4 * clampedValue4 * (3 - (clampedValue4 * 2)) * 1.5
        local clampedValue5 = math.clamp((a46 - 13.95) / 1.55, 0, 1)
        local v74 = (clampedValue5 * clampedValue5) * clampedValue5 * ((clampedValue5 * ((clampedValue5 * 6) - 15)) + 10)
        local y2 = (1 - v74) * (24 - y)
        local clampedValue6 = math.clamp((a46 - 14.26) / 1.2400000000000002, 0, 1)
        local v77 = (1 - (clampedValue6 * clampedValue6 * (3 - (clampedValue6 * 2)))) * 14

        if not (0 < v74) then
            v50 = v69 - Vector3.new(0, y, 0)
        else
            v50 = camStart.Position + Vector3.new(0, y2, 0) + vector34 * v77
        end

        local v78 = CFrame.new(v50) * CFrame.fromEulerAnglesYXZ(((v66 - 0.3141592653589793) * v74) + 0.3141592653589793, v67 + (((((v65 - v67) + math.pi) % math.tau) - math.pi) * v74), 0)

        if 1 <= v74 then
            v78 = camStart
        end

        return {cf = v78, fov = (((a45.fovStart or 70) - 58) * v74) + 58}
    end),
    cleanup = (function(a79)
        --[[
          name: cleanup
          line: 152
          upvalues:
            letters (copy, index: 1)
            v33 (copy, index: 2)
        ]]
        letters.hide(v33.title)
        letters.hideWord(v33.line)
        v33.title = nil
        v33.line = nil
    end)
}