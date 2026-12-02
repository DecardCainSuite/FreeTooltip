-- Free Tooltip - options window (LibFreeUI): free-standing (/ftip) or inside Free Hub.

local ADDON, ns = ...
local UI = LibStub("LibFreeUI-1.0")
local MEDIA = "Interface\\AddOns\\" .. ADDON .. "\\Media\\"

local kit = UI:New({ name = "FreeTooltipOptions", title = "Free Tooltip", sub = "Tooltips", addon = ADDON,
                     icon = MEDIA .. "icon", circle = MEDIA .. "circle", shadow = MEDIA .. "shadow", w = 860, h = 660 })
kit.o.tabs = { { "main", "Tooltips" }, { "profiles", "Profiles" } }

local function P() return ns.P() end
local function Get(k) return function() return P()[k] end end
local function Set(k) return function(v) P()[k] = v; ns.Changed(); kit:Refresh() end end

local function Build()
    local pages = kit:Build()
    local LX, RX, COLW = kit.LX, kit.RX, kit.COLW
    local p = pages.main
    kit:Caption(p, "Look", LX, 0)
    kit:SwitchRow(p, "Free suite look (dark, thin border)", LX, kit:Y(1), COLW, Get("style"), Set("style"))
    kit:SliderRow(p, "Background opacity", LX, kit:Y(2), COLW, Get("bgAlpha"), function(v) P().bgAlpha = v end, { lo = 0.3, hi = 1, step = 0.05, min = 0, max = 1 })
    kit:SwitchRow(p, "Border in class colour (players)", LX, kit:Y(3), COLW, Get("borderByClass"), Set("borderByClass"))
    kit:SwitchRow(p, "Border by reaction (NPCs)", LX, kit:Y(4), COLW, Get("borderByReaction"), Set("borderByReaction"))
    kit:SliderRow(p, "Scale", LX, kit:Y(5), COLW, Get("scale"), function(v) P().scale = v; ns.Changed() end, { lo = 0.6, hi = 1.6, step = 0.05, min = 0.4, max = 2 })
    kit:Caption(p, "Position", LX, kit:Y(7))
    kit:Segmented(p, { { "DEFAULT", "Game's corner" }, { "CURSOR", "At the cursor" } }, LX, kit:Y(8), COLW, Get("anchor"), Set("anchor"))
    kit:SliderRow(p, "Cursor offset X", LX, kit:Y(9), COLW, Get("cursorX"), function(v) P().cursorX = math.floor(v) end, { lo = -60, hi = 60, step = 2, min = -200, max = 200 })
    kit:SliderRow(p, "Cursor offset Y", LX, kit:Y(10), COLW, Get("cursorY"), function(v) P().cursorY = math.floor(v) end, { lo = -60, hi = 60, step = 2, min = -200, max = 200 })

    kit:Caption(p, "Units", RX, 0)
    kit:SwitchRow(p, "Player names in class colour", RX, kit:Y(1), COLW, Get("nameByClass"), Set("nameByClass"))
    kit:SwitchRow(p, "Guild with rank", RX, kit:Y(2), COLW, Get("guildRank"), Set("guildRank"))
    kit:SwitchRow(p, "What the unit targets", RX, kit:Y(3), COLW, Get("showTarget"), Set("showTarget"))
    kit:SwitchRow(p, "Level coloured by difficulty", RX, kit:Y(4), COLW, Get("levelByDifficulty"), Set("levelByDifficulty"))
    kit:SwitchRow(p, "Hide world tooltips in combat", RX, kit:Y(5), COLW, Get("hideInCombat"), Set("hideInCombat"))
    kit:Hint(p, "Hold Shift to see them anyway.", RX, kit:Y(6) + 6, COLW)
    kit:Caption(p, "Items and spells", RX, kit:Y(7))
    kit:SwitchRow(p, "Item level on equipment", RX, kit:Y(8), COLW, Get("itemLevel"), Set("itemLevel"))
    kit:Label(p, "IDs", RX, kit:Y(9) - 5)
    kit:Segmented(p, { { "ALWAYS", "Always" }, { "SHIFT", "With Shift" }, { "NEVER", "Never" } }, RX + 60, kit:Y(9), COLW - 60, Get("ids"), Set("ids"))
    kit:SwitchRow(p, "Vendor price (times the stack)", RX, kit:Y(10), COLW, Get("sellPrice"), Set("sellPrice"))
    kit:SwitchRow(p, "Which group members target it", LX, kit:Y(11), COLW, Get("targetedBy"), Set("targetedBy"))

    local pp = pages.profiles
    local PM = function() return ns.profiles end
    local function items(except)
        local out, m = {}, PM()
        if not m then return out end
        for _, name in ipairs(m:List()) do if not (except and name == m:Current()) then out[#out + 1] = { key = name, label = name } end end
        return out
    end
    kit:Caption(pp, "Profile", LX, 0)
    kit:Dropdown(pp, "This character", LX, kit:Y(1), COLW, function() return items(false) end,
        function() return PM() and PM():Current() end, function(v) if PM() then PM():Set(v); ns.Changed(); kit:Refresh() end end)
    kit:Dropdown(pp, "Copy settings", LX, kit:Y(2), COLW, function() return items(true) end,
        function() return "from another profile..." end, function(v) if PM() then PM():CopyFrom(v); ns.Changed(); kit:Refresh() end end)
    kit:Dropdown(pp, "Delete", LX, kit:Y(3), COLW, function() return items(true) end,
        function() return "choose a profile..." end, function(v) if PM() then PM():Delete(v); kit:Refresh() end end)
    local LFP = LibStub("LibFreeProfiles-1.0", true)
    local bExp = kit:Button(pp, "Export profile", 150, false, function()
        if LFP and PM() then LFP:ShowExport("Export Free Tooltip profile: " .. PM():Current(), PM():Export()) end
    end)
    bExp:SetPoint("TOPLEFT", RX, kit:Y(1)); kit:Flow(bExp, "TOPLEFT", RX, kit:Y(1))
    local bImp = kit:Button(pp, "Import profile", 150, false, function()
        if LFP and PM() then
            LFP:ShowImport("Import a Free Tooltip profile", "Imported", function(text, name)
                local ok, res = PM():Import(text, name)
                if ok then ns.Changed(); kit:Refresh() end
                return ok, res
            end)
        end
    end)
    bImp:SetPoint("LEFT", bExp, "RIGHT", 8, 0)
end

local function DoBuild() if not kit.frame then Build() end end
kit:RegisterHub("FreeTooltip", DoBuild, function(show) if ns.ApplyMinimapVisibility then ns.ApplyMinimapVisibility(show) end end)
function ns.Toggle()
    if not ns.GetDB() then return end
    kit:Toggle("FreeTooltip", DoBuild)
    kit:Refresh()
end
