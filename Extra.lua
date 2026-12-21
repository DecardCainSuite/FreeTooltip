-- Free Tooltip - more lines (0.2):
--   * vendor price of an item, times the stack under the mouse ("Sells for 1g 20s (x5)"), when the game does not
--     already show it;
--   * on a unit: which members of your group target it ("Targeted by: Megas, Cold").

local ADDON, ns = ...

-- pure: copper -> "1g 20s 5c"
function ns.Coins(c)
    c = math.floor(c or 0)
    local g, s, cu = math.floor(c / 10000), math.floor(c / 100) % 100, c % 100
    local t = {}
    if g > 0 then t[#t + 1] = "|cffffd25a" .. g .. "g|r" end
    if s > 0 then t[#t + 1] = "|cffc7c7cf" .. s .. "s|r" end
    if cu > 0 or #t == 0 then t[#t + 1] = "|cffeda55f" .. cu .. "c|r" end
    return table.concat(t, " ")
end

local function HasMoneyLine(tip)
    -- the game's own price line uses a money frame on the tooltip (shown while the merchant is open)
    return tip.shownMoneyFrames and tip.shownMoneyFrames > 0
end

local function OnItem(tip)
    if not ns.P().sellPrice or not tip or (tip.IsForbidden and tip:IsForbidden()) or not tip.GetItem then return end
    if HasMoneyLine(tip) then return end
    local _, link = tip:GetItem()
    if not ns.Str(link) then return end
    local price = select(11, C_Item.GetItemInfo(link))
    if not price or price <= 0 then return end
    local count = 1
    local owner = tip:GetOwner()
    if owner and owner.count and type(owner.count) == "number" and not ns.IsSecret(owner.count) then count = owner.count end
    tip:AddDoubleLine("Sells for", ns.Coins(price * count) .. (count > 1 and ("  |cff9a9fb0(x" .. count .. ")|r") or ""), 0.7, 0.71, 0.75, 1, 1, 1)
    tip:Show()
end

-- pure: names of the group members whose target is the unit
function ns.TargetedBy(members, isTarget)
    local out = {}
    for _, m in ipairs(members) do if isTarget(m.unit) then out[#out + 1] = m.name end end
    return out
end

local function OnUnit(tip)
    if not ns.P().targetedBy or tip ~= GameTooltip or (tip.IsForbidden and tip:IsForbidden()) then return end
    local _, unit = tip:GetUnit()
    if unit == nil or ns.IsSecret(unit) then if UnitExists("mouseover") then unit = "mouseover" else return end end
    if not IsInGroup() then return end
    local members = {}
    local raid = IsInRaid()
    for i = 1, (raid and GetNumGroupMembers() or GetNumSubgroupMembers()) do
        local u = raid and ("raid" .. i) or ("party" .. i)
        local name = UnitName(u)
        local isMe = UnitIsUnit(u, "player")   -- may be secret: a secret answer keeps the member, as before
        if ns.Str(name) and (ns.IsSecret(isMe) or not isMe) then
            local _, class = UnitClass(u)
            local c = class and RAID_CLASS_COLORS[class]
            members[#members + 1] = { unit = u, name = c and ("|c" .. (c.colorStr or "ffffffff") .. name .. "|r") or name }
        end
    end
    local names = ns.TargetedBy(members, function(u)
        local same = UnitIsUnit(u .. "target", unit)
        return not ns.IsSecret(same) and same
    end)
    if #names > 0 then tip:AddLine("Targeted by: " .. table.concat(names, ", "), 0.8, 0.8, 0.8, true); tip:Show() end
end

ns.Module("extra", function()
    if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
        TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tip) ns.Safe("price", OnItem, tip) end)
        TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Unit, function(tip) ns.Safe("targeted by", OnUnit, tip) end)
    end
end)
