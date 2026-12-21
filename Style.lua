-- Free Tooltip - look: the game's tooltips get the Free suite's dark background and a thin border, coloured by class
-- (players) or reaction (NPCs). Only the colours of the tooltip's own frame (its NineSlice) are changed, each time a
-- tooltip shows; nothing is replaced. A tooltip the game marks forbidden, or whose size reads secret, is left alone
-- (both seen in TipTac's Forever code).

local ADDON, ns = ...

local TIPS = { "GameTooltip", "ItemRefTooltip", "ShoppingTooltip1", "ShoppingTooltip2", "EmbeddedItemTooltip" }
local BG = { 0.070, 0.074, 0.085 }
local EDGE = { 0.22, 0.23, 0.26 }

local function Usable(tip)
    if not tip or (tip.IsForbidden and tip:IsForbidden()) then return false end
    if ns.IsSecret(tip:GetWidth()) then return false end
    return true
end

function ns.ColourTip(tip, r, g, b)
    if not ns.P().style or not Usable(tip) then return end
    local ns9 = tip.NineSlice
    if not ns9 then return end
    if ns9.SetCenterColor then ns9:SetCenterColor(BG[1], BG[2], BG[3], ns.P().bgAlpha or 0.92) end
    if ns9.SetBorderColor then
        if r then ns9:SetBorderColor(r, g, b, 1) else ns9:SetBorderColor(EDGE[1], EDGE[2], EDGE[3], 1) end
    end
end

-- the centre of a shared tooltip's frame only (its border is left to the caller, so a class colour survives)
function ns.BackdropTip(tip)
    if not ns.P().style or not Usable(tip) then return end
    local ns9 = tip.NineSlice
    if ns9 and ns9.SetCenterColor then ns9:SetCenterColor(BG[1], BG[2], BG[3], ns.P().bgAlpha or 0.92) end
end

ns.Module("style", function()
    for _, name in ipairs(TIPS) do
        local tip = _G[name]
        if tip and tip.HookScript then
            tip:HookScript("OnShow", function(self) ns.Safe("style", ns.ColourTip, self) end)
            -- already visible when this module loads: styled now, not at its next show
            if tip.IsShown and tip:IsShown() then ns.Safe("style", ns.ColourTip, tip) end
        end
    end
    -- the game sets the backdrop of shared tooltips (quest, comparison...) when it shows them: restyle the centre after it
    if type(SharedTooltip_SetBackdropStyle) == "function" then
        hooksecurefunc("SharedTooltip_SetBackdropStyle", function(tip) ns.Safe("style", ns.BackdropTip, tip) end)
    end
    local function Scale()
        local s = tonumber(ns.P().scale) or 1
        if GameTooltip and not InCombatLockdown() then GameTooltip:SetScale(s) end
    end
    Scale()
    ns.OnSetting(Scale)
end)
