-- Free Tooltip - position: tooltips that the game puts in its default corner can follow the cursor instead.
-- Post-hook on GameTooltip_SetDefaultAnchor (as TipTac does): only the game's own "default" placement is changed;
-- tooltips placed by an addon or a frame where they want stay where they are.

local ADDON, ns = ...

ns.Module("anchor", function()
    if not GameTooltip_SetDefaultAnchor then return end
    hooksecurefunc("GameTooltip_SetDefaultAnchor", function(tip, parent)
        local P = ns.P()
        if P.anchor ~= "CURSOR" or tip ~= GameTooltip then return end
        if tip.IsForbidden and tip:IsForbidden() then return end
        -- A forbidden parent (a secure frame of the game) must not become the tooltip's owner.
        if parent and parent.IsForbidden and parent:IsForbidden() then return end
        tip:SetOwner(parent or UIParent, "ANCHOR_CURSOR_RIGHT", tonumber(P.cursorX) or 20, tonumber(P.cursorY) or 0)
    end)
end)
