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
    levelByDifficulty = true,  -- level coloured like quest difficulty
    hideInCombat = false,      -- no tooltip for units in the world while you fight (Shift shows it)

    -- items and spells
    itemLevel = true,
    sellPrice = true,          -- "Sells for ..." on items (times the stack)
    targetedBy = true,         -- "Targeted by: ..." group members on unit tooltips
    ids = "SHIFT",             -- show item / spell IDs: ALWAYS, SHIFT (while Shift is held), NEVER

    -- position
    anchor = "CURSOR",         -- DEFAULT (the game's corner) | CURSOR
    cursorX = 20, cursorY = 0,
}
