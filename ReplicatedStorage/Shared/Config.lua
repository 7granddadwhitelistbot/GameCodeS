local v1 = {
    GAME_NAME = "Tribes",
    TEAM_SIZE = 3,
    DEFAULT_MODE = "3v3",
    MODES = {["3v3"] = {teamSize = 3, matchHumans = 6}, ["1v1"] = {teamSize = 1, matchHumans = 2}, ["2v2"] = {teamSize = 2, matchHumans = 4}, gungame = {teamSize = 1, matchHumans = 6, ffa = true, fighters = 6}},
    MENU_MODES = {"2v2", "3v3", "1v1"},
    FEATURED_MODE = nil,
    CLOSED_MODES = {gungame = true},
    DUEL_TROPHY_MULT = 0.65,
    DUO_TROPHY_MULT = 0.4,
    DUO_MMR_MULT = 0.5,
    DUEL_UNLOCK_MATCHES = 3,
    ROUNDS_TO_WIN = 3,
    INTRO_TIME = 3,
    INTRO_MAX_EXTRA = 4,
    PRE_ROUND_TIME = 8,
    LOADOUT_SWAP_CUTOFF = 0.3,
    ROUND_TIME = 60,
    OVERTIME_TIME = 25,
    OVERTIME_HOLD = 10,
    OVERTIME_DPS = 8,
    ROUND_END_TIME = 4,
    MATCH_END_TIME = 60,
    RESULTS_AUTO_REQUEUE = 20,
    REMATCH_GATHER = 5,
    RESULTS_SEARCH_HOLD = 60,
    CUSTOM_RESULTS_TIME = 15,
    MAX_HEALTH = 100,
    FALL_CREDIT_WINDOW = 8,
    ASSIST_MIN_DAMAGE = 20,
    ACTIVE_MIN_MOVE = 60,
    FORFEIT_MMR_FLOOR = 950,
    QUEUE_BOT_WAIT = 8,
    BOT_MOBILE_MULT = 0.75,
    FIRST_MATCH_MAP = "FrostfangPass",
    RANDOM_PICK_OFF = {OvergrownRuins = true},
    MATCH_BLOCKY = true,
    QUEUE_MIX_AFTER = 5,
    QUEUE_NEW_PLAYER_MATCHES = 3,
    QUEUE_MMR_WINDOW_BASE = 150,
    QUEUE_MMR_WINDOW_GROWTH = 15,
    QUEUE_MMR_WINDOW_MAX = 450,
    QUEUE_FRIENDS_WAIT = 30,
    QUEUE_FOUND_LEAD = 1,
    QUEUE_TICK = 0.25,
    QUEUE_REVEAL_FROM = 0.1,
    QUEUE_REVEAL_TO = 0.75,
    MATCH_HUMANS = 6,
    WELCOME_CARD = true,
    FIRST_MATCH_LOCAL_CAP = 6,
    FIRST_MATCH_LOCAL_CAP_SLOW = 3,
    FIRST_MATCH_SLOW_MS = 22,
    FIRST_MATCH_ROUNDS_TO_WIN = 2,
    FIRST_MATCH_RESPAWN = 3,
    FIRST_MATCH_HURRY = 12,
    STAGING_PLACE_ID = 133642991978378,
    ARENA_ORIGIN = Vector3.new(5000, 0, 0),
    ARENA_SPACING = 2500,
    ARENA_COLUMNS = 4,
    MAX_ARENAS = 12,
    LOBBY_CENTER = Vector3.new(0, 0, 0),
    LOBBY_HALF_SIZE = 300,
    LOBBY_RESPAWN_TIME = 1,
    DATASTORE_NAME = "TribesProfile_v1",
    WINS_STORE_NAME = "TribesWins_v1",
    TROPHIES_STORE_NAME = "TribesTrophies_v1",
    SEASON_TROPHIES_STORE_PREFIX = "TribesTrophies_",
    SEASON_BADGES = {s1 = 0},
    AUTOSAVE_INTERVAL = 90,
    SAVE_CONCURRENCY = 8,
    STARTING_MMR = 1000,
    UPDATE_COUNTDOWN = {title = "SEASON 1: LONG NIGHT", at = 1797008400, skyHours = 36, goldenHours = 6, shipped = "Season", OUT_FOR = 172800, ranks = {}},
    TRIBES = {"Wolf", "Raven", "Bear", "Eagle", "Serpent", "Boar", "Stag", "Lynx"},
    ALLY_COLOR = Color3.fromRGB(70, 170, 255),
    ENEMY_COLOR = Color3.fromRGB(255, 72, 72)
}

if game.PlaceId == v1.STAGING_PLACE_ID then
    v1.MENU_MODES = {"2v2", "3v3", "1v1"}
    v1.DUEL_UNLOCK_MATCHES = 0
end

function v1.Mode(modeKey)
    --[[
      name: Mode
      line: 220
      upvalues:
        v1 (copy, index: 1)
    ]]
    if type(modeKey) == "string" and v1.MODES[modeKey] then
        return modeKey
    end

    return v1.DEFAULT_MODE
end

function v1.TrophyMult(a3)
    --[[
      name: TrophyMult
      line: 225
      upvalues:
        v1 (copy, index: 1)
    ]]
    if a3 == "1v1" then
        return v1.DUEL_TROPHY_MULT
    end

    if a3 == "2v2" then
        return v1.DUO_TROPHY_MULT
    end

    return nil
end

function v1.PartyMax(a4)
    --[[
      name: PartyMax
      line: 235
      upvalues:
        v1 (copy, index: 1)
    ]]
    if a4 == "3v3" then
        return v1.TEAM_SIZE
    end

    if a4 == "2v2" then
        return 2
    end

    return 1
end

function v1.TeamMode(modeKey)
    --[[
      name: TeamMode
      line: 245
      upvalues:
        v1 (copy, index: 1)
    ]]
    local mode = type(modeKey) == "string" and v1.MODES[modeKey]
    return mode ~= nil and mode ~= false and 2 <= mode.teamSize and (mode.ffa ~= true)
end

function v1.IsFfa(modeKey)
    --[[
      name: IsFfa
      line: 251
      upvalues:
        v1 (copy, index: 1)
    ]]
    local mode = type(modeKey) == "string" and v1.MODES[modeKey]
    return mode ~= nil and mode ~= false and (mode.ffa == true)
end

function v1.Closed(closedModeKey)
    --[[
      name: Closed
      line: 257
      upvalues:
        v1 (copy, index: 1)
    ]]
    return type(closedModeKey) == "string" and v1.CLOSED_MODES[closedModeKey] == true
end

function v1.InMenu(target)
    --[[
      name: InMenu
      line: 262
      upvalues:
        v1 (copy, index: 1)
    ]]
    return target == v1.DEFAULT_MODE or table.find(v1.MENU_MODES, target) ~= nil
end

function v1.ArenaSlotCenter(a11)
    --[[
      name: ArenaSlotCenter
      line: 266
      upvalues:
        v1 (copy, index: 1)
    ]]
    local v12 = a11 - 1
    return v1.ARENA_ORIGIN + Vector3.new((v12 % v1.ARENA_COLUMNS) * v1.ARENA_SPACING, 0, (v12 // v1.ARENA_COLUMNS) * v1.ARENA_SPACING)
end

return v1