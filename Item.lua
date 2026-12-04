-- Free Tooltip - items and spells: item level on equipment, item and spell IDs (always, with Shift, or never).

local ADDON, ns = ...

-- pure: should IDs show for this setting and Shift state?
function ns.ShowIDs(mode, shift)
    if mode == "ALWAYS" then return true end
    if mode == "SHIFT" then return shift and true or false end
    return false
end

local function Has(tip, text)
    for i = 1, tip:NumLines() do
        local l = _G[(tip:GetName() or "") .. "TextLeft" .. i]
        local t = l and ns.Str(l:GetText())
        if t and t:find(text, 1, true) then return true end
    end
end

local function OnItem(tip)
    if not tip or (tip.IsForbidden and tip:IsForbidden()) or not tip.GetItem then return end
    local _, link = tip:GetItem()
    if not ns.Str(link) then return end
    local P = ns.P()
    local id = tonumber(link:match("item:(%d+)"))
    if P.itemLevel and C_Item and C_Item.GetDetailedItemLevelInfo then
        local _, _, _, _, _, _, _, _, equip, _, _, classID = C_Item.GetItemInfo(link)
        local ilvl = C_Item.GetDetailedItemLevelInfo(link)
        -- 0.3: weapons and armour only (this client says INVTYPE_NON_EQUIP_IGNORE for everything else)
        local gear = type(equip) == "string" and equip:find("^INVTYPE_") and equip ~= "INVTYPE_NON_EQUIP_IGNORE" and equip ~= "INVTYPE_BAG"
            and equip ~= "INVTYPE_AMMO" and equip ~= "INVTYPE_QUIVER" and (classID == nil or classID == 2 or classID == 4)
        if gear and ilvl and ilvl > 1 and not Has(tip, "Item level") and not Has(tip, (ITEM_LEVEL and ITEM_LEVEL:match("^(.-)%%")) or "Item Level") then
            tip:AddLine("Item level " .. ilvl, 1, 0.82, 0)
        end
    end
    if id and ns.ShowIDs(P.ids, IsShiftKeyDown()) then tip:AddDoubleLine("Item ID", id, 0.5, 0.52, 0.56, 0.7, 0.71, 0.75) end
    tip:Show()
end

local function OnSpell(tip)
    if not tip or (tip.IsForbidden and tip:IsForbidden()) or not tip.GetSpell then return end
    local _, id = tip:GetSpell()
    if ns.IsSecret(id) or not id then return end
    if ns.ShowIDs(ns.P().ids, IsShiftKeyDown()) then tip:AddDoubleLine("Spell ID", id, 0.5, 0.52, 0.56, 0.7, 0.71, 0.75); tip:Show() end
end

ns.Module("item", function()
    if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
        TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tip) ns.Safe("item", OnItem, tip) end)
        TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Spell, function(tip) ns.Safe("spell", OnSpell, tip) end)
    else
        for _, name in ipairs({ "GameTooltip", "ItemRefTooltip" }) do
            local tip = _G[name]
            if tip and tip:HasScript("OnTooltipSetItem") then tip:HookScript("OnTooltipSetItem", function(t) ns.Safe("item", OnItem, t) end) end
            if tip and tip:HasScript("OnTooltipSetSpell") then tip:HookScript("OnTooltipSetSpell", function(t) ns.Safe("spell", OnSpell, t) end) end
        end
    end
end)
