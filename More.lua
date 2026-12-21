-- Free Tooltip - more for units and items (0.3), read in TipTac's options list (no code copied):
--   * a health bar under unit tooltips (the game's own GameTooltipStatusBar, restyled: flat, class / reaction colour,
--     percent text; secret values go straight into the bar and the percent is drawn only when readable);
--   * "Elite", "Rare", "Boss" after the level, and the unit's state (AFK, DND, Dead, Ghost, Offline);
--   * compact: the PvP and faction lines the game adds are hidden;
--   * "PvP rank N" on players (off by default; kept in compact mode): the honour level the game gives, read only
--     when it is a plain number (a secret value or a missing function adds no line);
--   * items: how many you carry (bags, and bank when the game knows it) and the stack size;
--   * the tooltips' font (any font of the suite), off by default (the game's own font).

local ADDON, ns = ...
local LFM = LibStub("LibFreeMedia-1.0", true)
local WHITE = "Interface\\Buttons\\WHITE8x8"

local function Line(tip, i) return _G[(tip:GetName() or "") .. "TextLeft" .. i] end
local function UnitOf(tip)
    local _, unit = tip:GetUnit()
    if unit == nil or ns.IsSecret(unit) then if UnitExists("mouseover") then return "mouseover" end return nil end
    return unit
end

-- pure: tag for a classification ("elite", "rareelite", "rare", "worldboss")
local CLASS_TAG = { elite = "|cffffd25aElite|r", rareelite = "|cffc7c7cfRare Elite|r", rare = "|cffc7c7cfRare|r", worldboss = "|cffff6b61Boss|r" }
function ns.ClassTag(cl) return CLASS_TAG[cl] end
-- pure: the state words of a unit
function ns.StateTag(afk, dnd, dead, ghost, offline)
    local t = {}
    if offline then t[#t + 1] = "|cff9a9fb0Offline|r" end
    if dead then t[#t + 1] = "|cffff6b61Dead|r" elseif ghost then t[#t + 1] = "|cff9a9fb0Ghost|r" end
    if afk then t[#t + 1] = "|cffffd25aAFK|r" elseif dnd then t[#t + 1] = "|cffffd25aDND|r" end
    return #t > 0 and table.concat(t, " ") or nil
end
local function Yes(v) return v ~= nil and not ns.IsSecret(v) and v and true or false end

-- the PvP rank of a player: the honour level the modern client gives (ElvUI reads the same call on Forever).
-- Returns nil when the function is missing, the call fails, the value is secret, or the unit has no level.
function ns.PvpRankOf(unit)
    if type(UnitHonorLevel) ~= "function" or not unit then return nil end
    local ok, lvl = pcall(UnitHonorLevel, unit)
    if not ok or ns.IsSecret(lvl) or type(lvl) ~= "number" or lvl <= 0 then return nil end
    return math.floor(lvl)
end

-- ------------------------------------------------------------ health bar
local bar = GameTooltipStatusBar
local function StyleBar()
    if not bar or (bar.IsForbidden and bar:IsForbidden()) then return end
    local P = ns.P()
    if not P.healthBar then bar:SetAlpha(0); return end
    bar:SetAlpha(1)
    bar:SetStatusBarTexture((LFM and LFM.TexturePath and LFM:TexturePath(P.healthTexture or "flat", WHITE)) or WHITE)
    bar:SetHeight(tonumber(P.healthHeight) or 6)
    if not bar.ftBg then
        bar.ftBg = bar:CreateTexture(nil, "BACKGROUND"); bar.ftBg:SetAllPoints(); bar.ftBg:SetColorTexture(0, 0, 0, 0.6)
        bar.ftText = bar:CreateFontString(nil, "OVERLAY")
        bar.ftText:SetPoint("CENTER", 0, 0)
    end
    if LFM then LFM:SetFont(bar.ftText, P.font or "ARIALN", math.max(8, (tonumber(P.healthHeight) or 6) + 3), "OUTLINE") end
    bar.ftText:SetShown(P.healthText ~= false)
end
local function PaintBar(unit)
    if not bar or not ns.P().healthBar or (bar.IsForbidden and bar:IsForbidden()) then return end
    local r, g, b = 0.3, 0.75, 0.35
    if Yes(UnitIsPlayer(unit)) then
        local _, class = UnitClass(unit)
        local c = ns.Str(class) and RAID_CLASS_COLORS[class]
        if c then r, g, b = c.r, c.g, c.b end
    else
        local react = UnitReaction(unit, "player")
        if not ns.IsSecret(react) and react then
            if react <= 3 then r, g, b = 0.85, 0.25, 0.2 elseif react == 4 then r, g, b = 0.9, 0.8, 0.2 end
        end
    end
    bar:SetStatusBarColor(r, g, b)
    if bar.ftText and ns.P().healthText ~= false then
        local pct
        if UnitHealthPercent and CurveConstants and CurveConstants.ScaleTo100 then
            local ok, v = pcall(UnitHealthPercent, unit, true, CurveConstants.ScaleTo100); if ok then pct = v end
        end
        if pct ~= nil then
            if not pcall(bar.ftText.SetFormattedText, bar.ftText, "%d%%", pct) then bar.ftText:SetText("") end
        else
            local hp, max = UnitHealth(unit), UnitHealthMax(unit)
            if not ns.IsSecret(hp) and not ns.IsSecret(max) and max and max > 0 then bar.ftText:SetFormattedText("%d%%", math.floor(hp / max * 100 + 0.5))
            else bar.ftText:SetText("") end
        end
    end
end

-- ------------------------------------------------------------ unit lines
local PVP = PVP or "PvP"
local FACTIONS = { [FACTION_ALLIANCE or "Alliance"] = true, [FACTION_HORDE or "Horde"] = true }
local function OnUnit(tip)
    if tip ~= GameTooltip or not ns.TipReady(tip) then return end
    local unit = UnitOf(tip); if not unit then return end
    local P = ns.P()
    if P.classification and not Yes(UnitIsPlayer(unit)) and UnitClassification then
        local cl = UnitClassification(unit)
        local tag = ns.Str(cl) and ns.ClassTag(cl)
        if tag then
            for i = 2, math.min(5, tip:NumLines()) do
                local l = Line(tip, i); local t = l and ns.Str(l:GetText())
                if t and LEVEL and t:find(LEVEL, 1, true) and not t:find(tag, 1, true) then l:SetText(t .. " " .. tag); break end
            end
        end
    end
    if P.unitState then
        local tag = ns.StateTag(Yes(UnitIsAFK and UnitIsAFK(unit)), Yes(UnitIsDND and UnitIsDND(unit)), Yes(UnitIsDead and UnitIsDead(unit)),
            Yes(UnitIsGhost and UnitIsGhost(unit)), Yes(UnitIsPlayer(unit)) and UnitIsConnected and not Yes(UnitIsConnected(unit)))
        if tag then local l1 = Line(tip, 1); local t = l1 and ns.Str(l1:GetText()); if t then l1:SetText(t .. "  " .. tag) end end
    end
    if P.compact then
        for i = 2, tip:NumLines() do
            local l = Line(tip, i); local t = l and ns.Str(l:GetText())
            if t and (t == PVP or FACTIONS[t]) then l:SetText(""); l:Hide() end
        end
    end
    -- added after the compact pass, so it stays visible in compact mode
    if P.pvpRank and Yes(UnitIsPlayer(unit)) then
        local rank = ns.PvpRankOf(unit)
        if rank then tip:AddLine("PvP rank " .. rank, 0.8, 0.8, 0.8) end
    end
    PaintBar(unit)
    tip:Show()
end

-- ------------------------------------------------------------ items
-- pure: "12 in bags · 30 in the bank" / nil
function ns.CountLine(bags, total)
    if not bags or bags <= 0 and (not total or total <= 0) then return nil end
    local bank = (total or bags) - bags
    if bank > 0 then return bags .. " in bags · " .. bank .. " in the bank" end
    return bags .. " in bags"
end
local function OnItem(tip)
    if not tip or not ns.TipReady(tip) or not tip.GetItem then return end
    local _, link = tip:GetItem()
    if not ns.Str(link) then return end
    local P = ns.P()
    local id = tonumber(link:match("item:(%d+)"))
    if not id then return end
    if P.itemCount and C_Item and C_Item.GetItemCount then
        local okB, bags = pcall(C_Item.GetItemCount, id, false)
        local okT, total = pcall(C_Item.GetItemCount, id, true)
        local line = ns.CountLine(okB and bags or 0, okT and total or nil)
        if line then tip:AddLine("You have " .. line, 0.7, 0.71, 0.75) end
    end
    if P.stackSize then
        local stack = select(8, C_Item.GetItemInfo(link))
        if stack and stack > 1 then tip:AddDoubleLine("Stacks to", stack, 0.5, 0.52, 0.56, 0.7, 0.71, 0.75) end
    end
    tip:Show()
end

-- ------------------------------------------------------------ font
local saved = {}
local function ApplyFont()
    local P = ns.P()
    for _, name in ipairs({ "GameTooltipHeaderText", "GameTooltipText", "GameTooltipTextSmall" }) do
        local fo = _G[name]
        if fo and fo.GetFont then
            if not saved[name] then local p, s, f = fo:GetFont(); saved[name] = { p, s, f } end
            local o = saved[name]
            if P.tipFont and P.tipFont ~= "GAME" and LFM then
                local size = math.max(6, (o[2] or 12) + (tonumber(P.tipFontDelta) or 0))
                fo:SetFont(LFM:FontPath(P.tipFont), size, o[3] or "")
            elseif o[1] then fo:SetFont(o[1], o[2], o[3] or "") end
        end
    end
end

ns.Module("more", function()
    StyleBar(); ApplyFont()
    ns.OnSetting(function() StyleBar(); ApplyFont() end)
    if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
        TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Unit, function(tip) ns.Safe("more unit", OnUnit, tip) end)
        TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tip) ns.Safe("more item", OnItem, tip) end)
    end
    if bar and bar.HookScript then
        -- the game may show the bar again with its own alpha: re-assert the option on each show
        bar:HookScript("OnShow", function() ns.Safe("bar alpha", function() if not (bar.IsForbidden and bar:IsForbidden()) then bar:SetAlpha(ns.P().healthBar and 1 or 0) end end) end)
        bar:HookScript("OnValueChanged", function() local u = GameTooltip and select(2, GameTooltip:GetUnit()); if u and not ns.IsSecret(u) then ns.Safe("bar", PaintBar, u) elseif UnitExists("mouseover") then ns.Safe("bar", PaintBar, "mouseover") end end)
    end
end)
