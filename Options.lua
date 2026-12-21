-- Free Tooltip - options window (LibFreeUI): free-standing (/ftip) or inside Free Hub.

local ADDON, ns = ...
local UI = LibStub("LibFreeUI-1.0")
local MEDIA = "Interface\\AddOns\\" .. ADDON .. "\\Media\\"

local kit = UI:New({ name = "FreeTooltipOptions", title = "Free Tooltip", sub = "Tooltips", addon = ADDON,
                     icon = MEDIA .. "icon", circle = MEDIA .. "circle", shadow = MEDIA .. "shadow", w = 780, h = 600,
                     nav = {
                         { "Tooltips", { { "look", "Look" }, { "position", "Position" }, { "units", "Units" }, { "health", "Health bar" }, { "items", "Items and spells" }, { "font", "Font" } } },
                         { false, { { "profiles", "Profiles" } } },
                     } })
-- kit.o.tabs = { { "main", "Tooltips" }, { "profiles", "Profiles" } }   -- 0.2: two tabs; 0.3: side list (LibFreeUI 6)

local function P() return ns.P() end
local function Get(k) return function() return P()[k] end end
local function Set(k) return function(v) P()[k] = v; ns.Changed(); kit:Refresh() end end

local function Build()
    local pages = kit:Build()
    local c = kit:Column(pages.look)
    c:Section("Look")
    c:Switch("Free suite look (dark, thin border)", Get("style"), Set("style"))
    c:Slider("Background opacity", Get("bgAlpha"), function(v) P().bgAlpha = v end, { lo = 0.3, hi = 1, step = 0.05, min = 0, max = 1 })
    c:Slider("Scale", Get("scale"), function(v) P().scale = v; ns.Changed() end, { lo = 0.6, hi = 1.6, step = 0.05, min = 0.4, max = 2 })
    c:Section("Border")
    c:Switch("Border in class colour (players)", Get("borderByClass"), Set("borderByClass"))
    c:Switch("Border by reaction (NPCs)", Get("borderByReaction"), Set("borderByReaction"))

    c = kit:Column(pages.position)
    c:Section("Position")
    c:Choice("Place", { { "DEFAULT", "Game's corner" }, { "CURSOR", "At the cursor" } }, Get("anchor"), Set("anchor"))
    c:Slider("Cursor offset X", Get("cursorX"), function(v) P().cursorX = math.floor(v) end, { lo = -60, hi = 60, step = 2, min = -200, max = 200 })
    c:Slider("Cursor offset Y", Get("cursorY"), function(v) P().cursorY = math.floor(v) end, { lo = -60, hi = 60, step = 2, min = -200, max = 200 })

    c = kit:Column(pages.units)
    c:Section("Units")
    c:Switch("Player names in class colour", Get("nameByClass"), Set("nameByClass"))
    c:Switch("Guild with rank", Get("guildRank"), Set("guildRank"))
    c:Switch("Level coloured by difficulty", Get("levelByDifficulty"), Set("levelByDifficulty"))
    c:Switch("Elite, Rare, Boss after the level", Get("classification"), Set("classification"))
    c:Switch("AFK, DND, Dead, Offline after the name", Get("unitState"), Set("unitState"))
    c:Switch("Compact: hide the PvP and faction lines", Get("compact"), Set("compact"))
    c:Switch("PvP rank of players (also in compact)", Get("pvpRank"), Set("pvpRank"))
    c:Section("Targets")
    c:Switch("What the unit targets", Get("showTarget"), Set("showTarget"))
    c:Switch("Which group members target it", Get("targetedBy"), Set("targetedBy"))
    c:Section("Combat")
    c:Switch("Hide world tooltips in combat", Get("hideInCombat"), Set("hideInCombat"))
    c:Hint("Hold Shift to see them anyway.", true)

    c = kit:Column(pages.health)
    c:Section("Health bar")
    c:Switch("Health bar under unit tooltips", Get("healthBar"), Set("healthBar"))
    c:Switch("Percent on the bar", Get("healthText"), Set("healthText"))
    c:Slider("Height", Get("healthHeight"), function(v) P().healthHeight = math.floor(v); ns.Changed() end, { lo = 3, hi = 14, step = 1, min = 2, max = 24 })
    c:Texture("Texture", Get("healthTexture"), Set("healthTexture"))
    c:Hint("Class colour for players, red / yellow / green for NPCs by reaction.", true)

    c = kit:Column(pages.font)
    c:Section("Font")
    c:Dropdown("Tooltip font", function()
        local out = { { key = "GAME", label = "The game's font" } }
        local LFM = LibStub("LibFreeMedia-1.0", true)
        if LFM and LFM.ListFonts then for _, it in ipairs(LFM:ListFonts()) do out[#out + 1] = { key = it.key, label = it.label } end end
        return out
    end, Get("tipFont"), Set("tipFont"))
    c:Slider("Size offset", Get("tipFontDelta"), function(v) P().tipFontDelta = math.floor(v); ns.Changed() end, { lo = -3, hi = 4, step = 1, min = -6, max = 8 })
    c:Hint("Changes the font of every tooltip of the game. \"The game's font\" puts the original back.", true)

    c = kit:Column(pages.items)
    c:Section("Items and spells")
    c:Switch("Item level on equipment", Get("itemLevel"), Set("itemLevel"))
    c:Switch("Vendor price (times the stack)", Get("sellPrice"), Set("sellPrice"))
    c:Switch("How many you have (bags, bank)", Get("itemCount"), Set("itemCount"))
    c:Switch("Stack size", Get("stackSize"), Set("stackSize"))
    c:Choice("IDs", { { "ALWAYS", "Always" }, { "SHIFT", "With Shift" }, { "NEVER", "Never" } }, Get("ids"), Set("ids"))

    kit:ProfilesPage(pages.profiles, { mgr = function() return ns.profiles end, title = "Free Tooltip", switched = function() ns.Changed() end })
end

local function DoBuild() if not kit.frame then Build() end end
kit:RegisterHub("FreeTooltip", DoBuild, function(show) if ns.ApplyMinimapVisibility then ns.ApplyMinimapVisibility(show) end end)
function ns.Toggle()
    if not ns.GetDB() then return end
    kit:Toggle("FreeTooltip", DoBuild)
    kit:Refresh()
end
