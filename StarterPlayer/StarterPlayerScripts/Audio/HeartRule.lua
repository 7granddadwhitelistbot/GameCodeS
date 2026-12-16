local v1 = {LOW_HEALTH = 35, PHASES = {Live = true, Overtime = true}, FADE_HEAL = 0.6, FADE_CUT = 0.12}

function v1.Eval(a2)
    --[[
      name: Eval
      line: 37
      upvalues:
        v1 (copy, index: 1)
    ]]
    if a2.teleporting then
        return false, 1, "teleport"
    end

    if a2.state ~= "Match" then
        return false, 1, "notInMatch"
    end

    if type(a2.phase) ~= "string" or not v1.PHASES[a2.phase] then
        return false, 1, "phase"
    end

    if a2.replay then
        return false, 1, "replay"
    end

    if a2.spectating then
        return false, 1, "spectating"
    end

    if not a2.character or not a2.humanoid then
        return false, 1, "noCharacter"
    end

    if a2.alive == false or a2.health <= 0 then
        return false, 1, "dead"
    end

    if not (a2.maxHealth <= 0) then
        local health = a2.health

        if not (v1.LOW_HEALTH <= health) then
            return true, 1 + (0.25 * (1 - (a2.health / v1.LOW_HEALTH))), ""
        end
    end

    return false, 1, "healthy"
end

function v1.FadeFor(a4)
    --[[
      name: FadeFor
      line: 67
      upvalues:
        v1 (copy, index: 1)
    ]]
    if a4 == "healthy" then
        return v1.FADE_HEAL
    end

    return v1.FADE_CUT
end

return v1