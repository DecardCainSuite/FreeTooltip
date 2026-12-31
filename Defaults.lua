-- Free Tooltip - settings shipped with the addon (Decard's choices). Used only for a new profile.

local ADDON, ns = ...

ns.DEFAULTS = {
    -- look
    style = true,              -- dark background and thin border (Free suite look)
    bgAlpha = 0.92,
    borderByClass = true,      -- border in the player's class colour
    borderByReaction = true,   -- NPC border: red hostile, yellow neutral, green friendly
    scale = 1,

    -- units
    nameByClass = true,        -- player names in class colour
    guildRank = true,          -- "<Cain> Officer"
    showTarget = true,         -- "Target: Megas Magisos" / "Target: YOU"
    levelByDifficulty = true,  -- level in the game's difficulty colour
    hideInCombat = false,      -- no tooltip for units in the world while you fight (Shift shows it)

    -- items and spells
    itemLevel = true,
    sellPrice = true,          -- "Sells for ..." on items (times the stack)
    targetedBy = true,         -- "Targeted by: ..." group members on unit tooltips
    ids = "SHIFT",             -- show item / spell IDs: ALWAYS, SHIFT (while Shift is held), NEVER

    -- 0.3: more
    healthBar = true,          -- health bar under unit tooltips (class / reaction colour)
    healthText = true,         -- percent on the bar
    healthHeight = 6,
    classification = true,     -- "Elite", "Rare", "Boss" after the level
    unitState = true,          -- AFK, DND, Dead, Ghost, Offline after the name
    compact = true,            -- hide the PvP and faction lines
    pvpRank = false,           -- "PvP rank N" on players, shown even in compact mode (off by default)
    itemCount = true,          -- "You have 12 in bags · 30 in the bank"
    stackSize = true,          -- "Stacks to 20"
    tipFont = "GAME",          -- GAME = the game's font, or a Free suite font key
    tipFontDelta = 0,          -- size offset

    -- position
    anchor = "CURSOR",         -- DEFAULT (the game's corner) | CURSOR
    cursorX = 20, cursorY = 0,
}
