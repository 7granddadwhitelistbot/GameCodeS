local v1 = {
    LIST = {
        "Best of 5: win three rounds to take the match. One life per round.",
        "Arrows drop over distance: aim a little high on far targets.",
        "Headshots hit much harder. Aim for the head.",
        "Slide into cover, then jump out swinging.",
        "When the ring of fire closes in, fight in the middle or burn.",
        "Open LOADOUT and spend your gear points on any mix you like.",
        "Ammo is part of your loadout: bring enough arrows for the round.",
        "Heavy armor soaks damage but slows you down. Pick your trade-off.",
        "Hold block with the Iron Sword to soften hits from the front.",
        "Throwing knives: 5 per round. Make them count.",
        "Switch weapons any time from the hotbar.",
        "Stick with your team: two on one wins fights.",
        "Fireballs leave burning ground. Don't stand in it.",
        "Crossbows and muskets reload after every shot. Make it count."
    },
    GUN_GAME = {"Every kill hands you the next weapon. A kill with the last one wins.", "Your ammo never runs out in Gun Game: keep shooting.", "A kill heals you to full: chain your fights.", "You respawn out of sight near the fight, protected until you attack.", "The last weapon is your bare Fists: get in close, dash in with a punch."}
}
local v2 = 0
local v3 = 0

function v1.Next(a4)
    --[[
      name: Next
      line: 35
      upvalues:
        v1 (copy, index: 1)
        v3 (ref,  index: 2)
        v2 (ref,  index: 3)
    ]]
    local v5 = if a4 == "gungame" then v1.GUN_GAME else v1.LIST
    local length = #v5
    local v7 = math.random(1, length)
    local v8 = if a4 == "gungame" then v3 else v2

    if v7 == v8 then
        v7 = v7 % length + 1
    end

    if a4 ~= "gungame" then
        v2 = v7
    else
        v3 = v7
    end

    return v5[v7]
end

return v1