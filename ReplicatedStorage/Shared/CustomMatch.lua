local v1 = {CODE_LEN = 6, ALPHABET = "ABCDEFGHJKMNPQRSTUVWXYZ23456789", NAME_MAX = 28, NAME_MIN = 3, MAX_PLAYERS = 10, TEAM_SIZE = 3, MODES = {"3v3", "2v2", "1v1"}, DEFAULT_MODE = "3v3"}

function v1.Mode(a2)
    --[[
      name: Mode
      line: 33
      upvalues:
        v1 (copy, index: 1)
    ]]
    if a2 ~= "1v1" and a2 ~= "2v2" then
        return v1.DEFAULT_MODE
    end

    return a2
end

function v1.TeamSize(a3)
    --[[
      name: TeamSize
      line: 38
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v4 = v1.Mode(a3)

    if v4 == "1v1" then
        return 1
    end

    if v4 == "2v2" then
        return 2
    end

    return v1.TEAM_SIZE
end

function v1.ModeLabel(a5)
    --[[
      name: ModeLabel
      line: 44
      upvalues:
        v1 (copy, index: 1)
    ]]
    return string.upper(v1.Mode(a5))
end

v1.MODE_OPTIONS = {{id = "3v3", text = "3V3"}, {id = "2v2", text = "2V2"}, {id = "1v1", text = "1V1"}}

function v1.ModeDesc(a6)
    --[[
      name: ModeDesc
      line: 52
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v7 = v1.Mode(a6)

    if v7 == "1v1" then
        return "One on one", "person"
    end

    if v7 == "2v2" then
        return "Two a side", "three-people"
    end

    return "Three a side", "three-people"
end

v1.LIST_MAX = 40
v1.LIST_REFRESH = 5
v1.NO_REWARDS = "Custom matches don't give rewards"
local v8 = {}

for index = 1, #v1.ALPHABET do
    v8[string.sub(v1.ALPHABET, index, index)] = true
end

function v1.CleanCode(text: string)
    --[[
      name: CleanCode
      line: 81
      upvalues:
        v8 (copy, index: 1)
        v1 (copy, index: 2)
    ]]
    if type(text) ~= "string" then
        return ""
    end

    local parts = {}

    for v12 in string.gmatch(string.upper((string.sub(text, 1, 64))), ".") do
        if v8[v12] then
            table.insert(parts, v12)
            local partCount = #parts

            if v1.CODE_LEN <= partCount then
                break
            end
        end
    end

    return table.concat(parts)
end

function v1.ValidCode(a14)
    --[[
      name: ValidCode
      line: 98
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v15 = v1.CleanCode(a14)

    if #v15 == v1.CODE_LEN and type(a14) == "string" and #a14 <= 64 then
        return v15
    end

    return nil
end

function v1.FormatCode(text: string)
    --[[
      name: FormatCode
      line: 107
      upvalues:
        v1 (copy, index: 1)
    ]]
    if #text ~= v1.CODE_LEN then
        return text
    end

    return string.sub(text, 1, 3) .. " " .. string.sub(text, 4)
end

function v1.CleanName(text: string)
    --[[
      name: CleanName
      line: 116
      upvalues:
        v1 (copy, index: 1)
    ]]
    if type(text) ~= "string" then
        return ""
    end

    local substring = string.sub(text, 1, 200)
    local text2 = string.gsub(substring, "[%c]", " ")
    local text3 = string.gsub(text2, "%s+", " ")
    local text4 = string.match(text3, "^%s*(.-)%s*$") or ""

    if not utf8.len(text4) then
        return ""
    end

    local length = utf8.len(text4)

    if v1.NAME_MAX < length then
        local v23 = utf8.offset(text4, v1.NAME_MAX + 1) or #text4 + 1
        local substring2 = string.sub(text4, 1, v23 - 1)
        text4 = string.match(substring2, "^(.-)%s*$") or substring2
    end

    return text4
end

function v1.DefaultName(a25)
    --[[
      name: DefaultName
      line: 135
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v26 = v1.CleanName(a25 .. "'s match")

    if v26 ~= "" then
        return v26
    end

    return "Custom match"
end

function v1.Deal(a27, a28, a29)
    --[[
      name: Deal
      line: 146
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v30 = a28 or Random.new()
    local v31 = a29 or v1.TEAM_SIZE
    local v32 = {{}, {}}
    local v33 = {}
    local v34 = {}

    for _, v36 in a27 do
        local team = v36.team

        if team == 1 or team == 2 then
            local v38 = if #v32[team] < v31 then v32[team] else v33
            table.insert(v38, v36.id)
        else
            table.insert(v34, v36.id)
        end
    end

    local v39 = (v31 * 2) - #v32[1] - #v32[2]
    local v40 = {}

    for v41, v42 in v34 do
        local v43 = if v41 <= v39 then v40 else v33
        table.insert(v43, v42)
    end

    for index = #v40, 2, -1 do
        local v45 = v30:NextInteger(1, index)
        v40[index], v40[v45] = v40[v45], v40[index]
    end

    for _, v47 in v40 do
        local v48 = if #v32[2] < #v32[1] then v32[2] else v32[1]
        table.insert(v48, v47)
    end

    return v32[1], v32[2], v33
end

return v1