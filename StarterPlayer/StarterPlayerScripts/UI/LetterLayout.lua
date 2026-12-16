return {
    Place = (function(a1, callback)
        --[[
          name: Place
          line: 16
        ]]
        local v3 = {}

        for _, v5 in utf8.codes(a1) do
            table.insert(v3, utf8.char(v5))
        end

        local v6 = callback(a1)
        local v7 = {}
        local v8 = ""
        local v9 = v8

        for index, char in v3 do
            v9 ..= char

            if char ~= " " then
                local v12 = callback(v9)
                local w = callback(char)
                table.insert(v7, {index = index, char = char, x = v12 - (w / 2) - (v6 / 2), w = w})
            end
        end

        return v7, v6
    end)
}