local ns = NS
local pass, fail = 0, 0
local function eq(n, g, w) if g == w then pass = pass + 1 else fail = fail + 1; io.write("FAIL " .. n .. "\n   got:  " .. tostring(g) .. "\n   want: " .. tostring(w) .. "\n") end end
LEVEL = "Level"
-- a fake GameTooltip with lines
local lines = {}
local function mkline(i) local l = CreateFrame("Frame", "GameTooltipTextLeft" .. i); l._text = ""; l.SetTextColor = function(self, r, g, b) self._rgb = { r, g, b } end; return l end
for i = 1, 6 do lines[i] = mkline(i) end
GameTooltip = CreateFrame("Frame", "GameTooltip")
GameTooltip._lines = 3
GameTooltip.NumLines = function(self) return self._lines end
GameTooltip.AddLine = function(self, t) self._lines = self._lines + 1; lines[self._lines]._text = t end
GameTooltip.GetUnit = function() return "Megas Magisos", "mouseover" end
GameTooltip.GetOwner = function() return UIParent end
GameTooltip.IsForbidden = function() return false end
GameTooltip.NineSlice = { SetCenterColor = function(_, r, g, b, a) CENTER = a end, SetBorderColor = function(_, r, g, b) BORDER = { r, g, b } end }
lines[1]._text = "Megas Magisos"; lines[2]._text = "<Cain>"; lines[3]._text = "Level 24 Human Mage (Player)"
UnitExists = function(u) return u == "mouseover" or u == "mouseovertarget" end
UnitIsPlayer = function(u) return true end
UnitClass = function(u) return "Mage", "MAGE" end
UnitLevel = function() return 24 end
UnitIsUnit = function(a, b) return a == "mouseovertarget" and b == "player" end
GetGuildInfo = function(u) if u == "player" then return "Cain", "GM" end return "Cain", "Officer" end
GetQuestDifficultyColor = function() return { r = 0.5, g = 0.5, b = 0.5 } end   -- the quest rule, not used any more
C_PlayerInfo = C_PlayerInfo or {}
C_PlayerInfo.GetContentDifficultyCreatureForPlayer = function() return 2 end
GetDifficultyColor = function(d) return d == 2 and { r = 1, g = 1, b = 0 } or nil end
UnitReaction = function() return 5 end
CALLS = {}
TooltipDataProcessor = { AddTooltipPostCall = function(kind, fn) local prev = CALLS[kind]; CALLS[kind] = prev and function(t) prev(t); fn(t) end or fn end }
Enum = { TooltipDataType = { Unit = 2, Item = 0, Spell = 1 } }
GameTooltip_SetDefaultAnchor = function() end

FIRE("ADDON_LOADED", "FreeTooltip"); FIRE("PLAYER_LOGIN")
eq("no init error", #(FreeTooltipDB.errors or {}), 0)
for _, e in ipairs(FreeTooltipDB.errors or {}) do io.write("  init error: " .. e.where .. ": " .. e.msg .. "\n") end
eq("guild line", ns.GuildLine("<Cain>", "Cain", "Officer"), "<Cain> |cff9a9fb0Officer|r")
eq("guild other", ns.GuildLine("Level 3", "Cain", "Officer"), nil)
eq("level line", ns.LevelLine("Level 24 Human Mage", "ffffff00"), "Level |cffffff0024|r Human Mage")
eq("level ??", ns.LevelLine("Level ?? Elite", "ffff0000"), "Level |cffff0000??|r Elite")
eq("ids always", ns.ShowIDs("ALWAYS", false), true); eq("ids shift no", ns.ShowIDs("SHIFT", false), false); eq("ids shift yes", ns.ShowIDs("SHIFT", true), true)
CALLS[2](GameTooltip)
eq("name coloured", lines[1]._rgb and lines[1]._rgb[1], 0.25)
eq("rank added", lines[2]._text, "<Cain> |cff9a9fb0Officer|r")
eq("same guild green", lines[2]._rgb and lines[2]._rgb[1], 0.45)
eq("level coloured", lines[3]._text, "Level |cffffff0024|r Human Mage (Player)")
eq("target you", lines[4]._text, "Target: |cffff6b61YOU|r")
eq("class border", BORDER and BORDER[1], 0.25)
eq("no runtime error", #(FreeTooltipDB.errors or {}), 0)
for _, e in ipairs(FreeTooltipDB.errors or {}) do io.write("  error: " .. e.where .. ": " .. e.msg .. "\n") end
io.write(string.format("%d passed, %d failed\n", pass, fail))
pass, fail = 0, 0
eq("coins", (ns.Coins(12345):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")), "1g 23s 45c")
local n = ns.TargetedBy({ { unit = "party1", name = "A" }, { unit = "party2", name = "B" } }, function(u) return u == "party2" end)
eq("targeted by", n[1], "B"); eq("targeted by count", #n, 1)
io.write(string.format("0.2: %d passed, %d failed\n", pass, fail))

-- 0.3
do
    local pass, fail = 0, 0
    local function eq(n, g, w) if g == w then pass = pass + 1 else fail = fail + 1; io.write("FAIL " .. n .. " got " .. tostring(g) .. " want " .. tostring(w) .. "\n") end end
    local ns = NS
    eq("class tag elite", ns.ClassTag("elite") ~= nil, true)
    eq("class tag normal", ns.ClassTag("normal"), nil)
    eq("state none", ns.StateTag(false, false, false, false, false), nil)
    eq("state afk dead", (ns.StateTag(true, false, true, false, false) or ""):find("Dead") ~= nil, true)
    eq("count bags", ns.CountLine(12, 12), "12 in bags")
    eq("count bank", ns.CountLine(12, 42), "12 in bags · 30 in the bank")
    eq("count none", ns.CountLine(0, 0), nil)
    eq("defaults", ns.P().healthBar and ns.P().tipFont, "GAME")
    ns.Toggle()
    eq("no error", #(FreeTooltipDB.errors or {}), 0)
    for _, e in ipairs(FreeTooltipDB.errors or {}) do io.write("  error: " .. e.where .. ": " .. e.msg .. "\n") end
    io.write(string.format("0.3: %d passed, %d failed\n", pass, fail))
end

-- audit (0.4.1): a tooltip is writable only when a plain read works; the backdrop centre is restyled after the game
do
    local pass, fail = 0, 0
    local function eq(n, g, w) if g == w then pass = pass + 1 else fail = fail + 1; io.write("FAIL " .. n .. " got " .. tostring(g) .. " want " .. tostring(w) .. "\n") end end
    local ns = NS
    eq("forbidden not ready", ns.TipReady({ IsForbidden = function() return true end, GetWidth = function() return 1 end }), false)
    eq("restricted not ready", ns.TipReady({ IsForbidden = function() return false end, GetWidth = function() error("restricted") end }), false)
    eq("plain tip ready", ns.TipReady(GameTooltip), true)
    eq("nil not ready", ns.TipReady(nil), false)
    local centre
    local shared = { IsForbidden = function() return false end, GetWidth = function() return 400 end,
        NineSlice = { SetCenterColor = function(_, r, g, b, a) centre = a end, SetBorderColor = function() error("border touched") end } }
    ns.P().style = true
    ns.BackdropTip(shared)
    eq("backdrop centre set", centre, ns.P().bgAlpha or 0.92)
    eq("no runtime error (audit)", #(FreeTooltipDB.errors or {}), 0)
    io.write(string.format("0.4.1: %d passed, %d failed\n", pass, fail))
end

-- 0.5.2: a secret class (battlegrounds) raises when used as a key; the tooltip is still completed
do
    local pass, fail = 0, 0
    local function eq(n, g, w) if g == w then pass = pass + 1 else fail = fail + 1; io.write("FAIL " .. n .. " got " .. tostring(g) .. " want " .. tostring(w) .. "\n") end end
    local ns = NS
    setmetatable(RAID_CLASS_COLORS, { __index = function(_, k) if k == SECRET then error("attempted to index a table that cannot be indexed with secret keys") end end })
    local realClass, realIs, realName, realGroup, realNum = UnitClass, UnitIsUnit, UnitName, IsInGroup, GetNumSubgroupMembers
    UnitClass = function() return SECRET, SECRET end
    UnitIsUnit = function(a, b) return a == "party1target" end
    UnitName = function(u) return u == "party1" and "Ally" or "Other" end
    IsInGroup = function() return true end
    IsInRaid = function() return false end
    GetNumSubgroupMembers = function() return 1 end
    ns.P().showTarget, ns.P().targetedBy = true, true
    FreeTooltipDB.errors = {}
    GameTooltip._lines = 3
    lines[1]._rgb = nil
    lines[2]._text = "<Cain>"; lines[3]._text = "Level 24 Human Mage (Player)"
    CALLS[2](GameTooltip)
    eq("secret class: no error", #FreeTooltipDB.errors, 0)
    for _, e in ipairs(FreeTooltipDB.errors) do io.write("  error: " .. e.where .. ": " .. e.msg .. "\n") end
    eq("secret class: name keeps the game's colour", lines[1]._rgb, nil)
    eq("secret class: guild rank", lines[2]._text, "<Cain> |cff9a9fb0Officer|r")
    eq("secret class: level", lines[3]._text, "Level |cffffff0024|r Human Mage (Player)")
    eq("secret class: target", lines[4]._text, "Target: Other")
    eq("secret class: targeted by", lines[5]._text, "Targeted by: Ally")
    UnitClass, UnitIsUnit, UnitName, IsInGroup, GetNumSubgroupMembers = realClass, realIs, realName, realGroup, realNum
    io.write(string.format("0.5.2: %d passed, %d failed\n", pass, fail))
end

-- 0.5.4: the level takes the game's colour for the unit, not the quest colour
do
    pass, fail = 0, 0
    local names = { [0] = "trivial", "standard", "difficult", "verydifficult", "impossible" }
    QuestDifficultyColors = { trivial = { r = 0.5, g = 0.5, b = 0.5 }, standard = { r = 0.25, g = 0.75, b = 0.25 },
        difficult = { r = 1, g = 0.82, b = 0 }, verydifficult = { r = 1, g = 0.5, b = 0.25 }, impossible = { r = 1, g = 0.1, b = 0.1 } }
    GetDifficultyColor = function(d) return QuestDifficultyColors[names[d]] end
    GetQuestDifficultyColor = function() return QuestDifficultyColors.trivial end
    local answer
    C_PlayerInfo = C_PlayerInfo or {}
    C_PlayerInfo.GetContentDifficultyCreatureForPlayer = function() if answer == "error" then error("no unit") end return answer end
    local function is(label, level, want)
        local r, g, b = ns.LevelColour("mouseover", level)
        local c = QuestDifficultyColors[want]
        eq(label, r .. "/" .. g .. "/" .. b, c.r .. "/" .. c.g .. "/" .. c.b)
    end
    for d = 0, 4 do answer = d; is("0.5.4 game says " .. names[d], 53, names[d]) end
    -- no usable answer: the rule of the game's own nameplate
    UnitEffectiveLevel = function() return 60 end
    C_QuestLog = C_QuestLog or {}; C_QuestLog.GetTrivialRange = function() return 8 end
    for _, a in ipairs({ "error", SECRET }) do
        answer = a
        is("0.5.4 fallback 51", 51, "trivial"); is("0.5.4 fallback 53", 53, "standard"); is("0.5.4 fallback 57", 57, "standard")
        is("0.5.4 fallback 58", 58, "difficult"); is("0.5.4 fallback 63", 63, "verydifficult"); is("0.5.4 fallback 65", 65, "impossible")
    end
    eq("0.5.4 skull", (select(2, ns.LevelColour("mouseover", -1))), 0.2)
    eq("0.5.4 nothing logged", #FreeTooltipDB.errors, 0)
    io.write(string.format("0.5.4: %d passed, %d failed\n", pass, fail))
end
