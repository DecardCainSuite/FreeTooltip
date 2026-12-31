-- Free Tooltip - unit tooltips: name in class colour, border by class / reaction, guild with rank, level coloured by
-- difficulty, what the unit targets ("Target: YOU" in red). Lines the game wrote are only recoloured or completed;
-- one line is added for the target. A unit the game hides behind a secret value is looked up as "mouseover"
-- (TipTac's Forever code does the same); anything secret is skipped.

local ADDON, ns = ...

local function Line(tip, i) return _G[(tip:GetName() or "") .. "TextLeft" .. i] end

-- pure: "<Cain>" -> "<Cain> Officer" (the game's guild line, completed with the rank)
function ns.GuildLine(text, guild, rank)
    if type(text) ~= "string" or not guild or not rank or rank == "" then return nil end
    if text == guild or text == "<" .. guild .. ">" then return text .. " |cff9a9fb0" .. rank .. "|r" end
end

-- pure: recolour the first number of a "Level 24 ..." line
function ns.LevelLine(text, hex)
    if type(text) ~= "string" or not hex then return nil end
    local s, e = text:find("%d+")
    if not s then
        s, e = text:find("%?%?")
        if not s then return nil end
    end
    return text:sub(1, s - 1) .. "|c" .. hex .. text:sub(s, e) .. "|r" .. text:sub(e + 1)
end

local function Hex(c) return string.format("ff%02x%02x%02x", math.floor(c.r * 255), math.floor(c.g * 255), math.floor(c.b * 255)) end

-- 0.5.4: the colour of a level, asked to the game for this very unit, as its own target frame does.
-- GetQuestDifficultyColor (used before) follows the quest rule: on Forever it turned grey too early.
-- When the game does not answer: the rule of its own nameplate level (Blizzard_NamePlateLevelFrame, Camelot).
function ns.LevelColour(unit, level)
    if level <= 0 then return 1, 0.2, 0.2 end
    if C_PlayerInfo and C_PlayerInfo.GetContentDifficultyCreatureForPlayer and GetDifficultyColor then
        local ok, d = pcall(C_PlayerInfo.GetContentDifficultyCreatureForPlayer, unit)
        if ok and not ns.IsSecret(d) and d then
            local c = GetDifficultyColor(d)
            if c then return c.r, c.g, c.b end
        end
    end
    local mine = UnitEffectiveLevel and UnitEffectiveLevel("player") or UnitLevel("player")
    local range = C_QuestLog and C_QuestLog.GetTrivialRange and C_QuestLog.GetTrivialRange()
    if QuestDifficultyColors and not ns.IsSecret(mine) and mine and not ns.IsSecret(range) and range then
        local diff = level - mine
        local c = QuestDifficultyColors[(diff < -range and "trivial") or (diff <= -3 and "standard")
            or (diff <= 2 and "difficult") or (diff <= 4 and "verydifficult") or "impossible"]
        if c then return c.r, c.g, c.b end
    end
    return 1, 0.82, 0
end

local function UnitOf(tip)
    local _, unit = tip:GetUnit()
    if unit == nil or ns.IsSecret(unit) then
        if UnitExists("mouseover") then unit = "mouseover" else return nil end
    end
    return unit
end

local function OnUnit(tip)
    if tip ~= GameTooltip or not ns.TipReady(tip) then return end
    local P = ns.P()
    local unit = UnitOf(tip)
    if not unit then return end
    if P.hideInCombat and InCombatLockdown() and not IsShiftKeyDown() and tip:GetOwner() == UIParent then tip:Hide() return end

    local isPlayer = UnitIsPlayer(unit)
    local r, g, b
    if isPlayer then
        local _, class = UnitClass(unit)
        -- the class can be secret (battlegrounds): a secret key is an error, so the game's own colours stay then
        local c = ns.Str(class) and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
        if c then
            if P.nameByClass then local l1 = Line(tip, 1); if l1 then l1:SetTextColor(c.r, c.g, c.b) end end
            if P.borderByClass then r, g, b = c.r, c.g, c.b end
        end
        if P.guildRank and GetGuildInfo then
            local guild, rank = GetGuildInfo(unit)
            if ns.Str(guild) and ns.Str(rank) then
                for i = 2, math.min(4, tip:NumLines()) do
                    local l = Line(tip, i)
                    local t = l and ns.Str(l:GetText())
                    local new = t and ns.GuildLine(t, guild, rank)
                    if new then
                        l:SetText(new)
                        local mine = GetGuildInfo("player")
                        if mine == guild then l:SetTextColor(0.45, 0.85, 0.5) end
                        break
                    end
                end
            end
        end
    elseif P.borderByReaction then
        local react = UnitReaction(unit, "player")
        if react then
            if react <= 3 then r, g, b = 0.85, 0.25, 0.2 elseif react == 4 then r, g, b = 0.9, 0.8, 0.2 else r, g, b = 0.3, 0.8, 0.35 end
        end
    end

    if P.levelByDifficulty then
        local level = UnitLevel(unit)
        if not ns.IsSecret(level) and level then
            local lr, lg, lb = ns.LevelColour(unit, level)
            local c = { r = lr, g = lg, b = lb }
            for i = 2, math.min(5, tip:NumLines()) do
                local l = Line(tip, i)
                local t = l and ns.Str(l:GetText())
                if t and LEVEL and t:find(LEVEL, 1, true) then
                    local new = ns.LevelLine(t, Hex(c))
                    if new then l:SetText(new) end
                    break
                end
            end
        end
    end

    if P.showTarget then
        local tu = unit .. "target"
        if UnitExists(tu) then
            local name = UnitName(tu)
            if not ns.IsSecret(name) and name then
                local isMe = UnitIsUnit(tu, "player")   -- may be secret: only a plain true counts as "YOU"
                if not ns.IsSecret(isMe) and isMe then
                    tip:AddLine("Target: |cffff6b61YOU|r", 0.8, 0.8, 0.8)
                else
                    local _, tc = UnitClass(tu)
                    local c = UnitIsPlayer(tu) and ns.Str(tc) and RAID_CLASS_COLORS[tc]
                    tip:AddLine("Target: " .. (c and ("|c" .. Hex(c) .. name .. "|r") or name), 0.8, 0.8, 0.8)
                end
            end
        end
    end

    ns.ColourTip(tip, r, g, b)
    tip:Show()
end

ns.Module("unit", function()
    if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
        TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Unit, function(tip) ns.Safe("unit", OnUnit, tip) end)
    elseif GameTooltip and GameTooltip:HasScript("OnTooltipSetUnit") then
        GameTooltip:HookScript("OnTooltipSetUnit", function(tip) ns.Safe("unit", OnUnit, tip) end)
    end
end)
