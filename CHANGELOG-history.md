# Free Tooltip — changelog

Newest first. Each release's notes come from `CHANGELOG.md` at the time it was published.

## Free Tooltip 0.5.5

- **New icon**: the whole Free suite has new icons, one object per addon in the same colours, easier to tell apart in the AddOns list and in Free Hub.

## Free Tooltip 0.5.4

- **Level colour**: the level now has the same colour as in the game (grey, green, yellow, orange, red). Mobs that should be green could be shown in grey.

## Free Tooltip 0.5.3

- **Drop-down lists in Free Hub**: clicking a line of an open list works again.

## Free Tooltip 0.5.2

- **Player tooltips in battlegrounds**: the game can hide a player's class there, and the tooltip then stopped half-way (no guild rank, level colour or target line). It is now completed, without the class colour when the class is hidden.

## Free Tooltip 0.5.1

- **Narrower options**: rows, tabs and the side list are tighter, so the options fit in a much smaller Free Hub window.

## Free Tooltip 0.5.0

- **PvP rank** on player tooltips (option, off by default): a "PvP rank N" line from the honour level the game gives. It is kept in compact mode. No line appears when the game gives no readable value.
- **Audit fixes**: tooltips are written to only when the game gives a plain read of their size, not only when `IsForbidden` says so. The default-anchor hook logs its errors instead of raising them into the game. Tooltips already visible when the addon loads are styled at once. Shared tooltips (quest, comparison) keep the Free background. The health bar's alpha is re-applied on each show.

## Free Tooltip 0.4.0

- **Cursor anchor with a protected owner**: when the owner of a tooltip is protected or missing, the tooltip now follows the cursor (UIParent is used as its owner). It no longer stays where the game puts it, as 0.3.2 said.
- **Hidden values in unit lines**: when the game hides whether a unit is you, the "Target: YOU" and group-target lines no longer read that value directly.

## Free Tooltip 0.3.1

- **Profiles under your full name**: names have a space on this server and the game gave the first name only, so two characters with the same first name (Decard Exe, Decard Cainn) shared their profile. Each character is now known by its full name and takes over the profile it had (its own copy when it was its old personal profile).
- **Windows in combat**: the options window closes when a fight starts and opens again when it ends (open in a fight, it could not be closed and Escape only emptied it).

## Free Tooltip 0.3.0

- **Health bar** under unit tooltips: flat, in class colour (players) or by reaction (NPCs), with the percent; height and texture can be set.
- **Elite, Rare, Boss** after the level, and **AFK, DND, Dead, Ghost, Offline** after the name.
- **Compact**: the PvP and faction lines are hidden.
- Items: **how many you have** (bags, and bank once you have opened it) and the **stack size**.
- **Tooltip font**: any font of the suite, with a size offset (the game's own font by default).
- Fix: the item level showed on items that are not gear (hearthstone, food...).

## Free Tooltip 0.2.0

- **Options window**: a side list (look, position, units, items and spells, profiles), one column, every control aligned.
- Profiles: a character whose realm the game never gives (seen on this server) keeps its own profile; the Free UI layout could land on a profile shared by such characters.
- **Vendor price** on items, times the stack under the mouse ("Sells for 1g 20s (x5)"), when the game does not show it already.
- **Targeted by**: on a unit, the members of your group who target it, in class colours.

## Free Tooltip 0.1.0

First version.

- **Free suite look**: dark background, thin border; border in the player's class colour, or by reaction for NPCs (red, yellow, green). Background opacity and scale are yours to set.
- **Players**: name in class colour, guild line completed with the rank (green when it is your guild), level coloured by difficulty, and what they target ("Target: YOU" in red).
- **Items and spells**: item level on equipment; item and spell IDs always, with Shift, or never.
- **At the cursor**: tooltips the game puts in its corner can follow the cursor instead (offsets adjustable).
- Option to hide world tooltips during a fight (Shift still shows them).
- Options in Free Hub (or `/ftip`), per-character profiles with export and import.

## Free Tooltip 0.3.0

- **Health bar** under unit tooltips: flat, in class colour (players) or by reaction (NPCs), with the percent; height and texture can be set.
- **Elite, Rare, Boss** after the level, and **AFK, DND, Dead, Ghost, Offline** after the name.
- **Compact**: the PvP and faction lines are hidden.
- Items: **how many you have** (bags, and bank once you have opened it) and the **stack size**.
- **Tooltip font**: any font of the suite, with a size offset (the game's own font by default).
- Fix: the item level showed on items that are not gear (hearthstone, food...).

## Free Tooltip 0.2.0

- **Options window**: a side list (look, position, units, items and spells, profiles), one column, every control aligned.
- Profiles: a character whose realm the game never gives (seen on this server) keeps its own profile; the Free UI layout could land on a profile shared by such characters.
- **Vendor price** on items, times the stack under the mouse ("Sells for 1g 20s (x5)"), when the game does not show it already.
- **Targeted by**: on a unit, the members of your group who target it, in class colours.

## Free Tooltip 0.1.0

First version.

- **Free suite look**: dark background, thin border; border in the player's class colour, or by reaction for NPCs (red, yellow, green). Background opacity and scale are yours to set.
- **Players**: name in class colour, guild line completed with the rank (green when it is your guild), level coloured by difficulty, and what they target ("Target: YOU" in red).
- **Items and spells**: item level on equipment; item and spell IDs always, with Shift, or never.
- **At the cursor**: tooltips the game puts in its corner can follow the cursor instead (offsets adjustable).
- Option to hide world tooltips during a fight (Shift still shows them).
- Options in Free Hub (or `/ftip`), per-character profiles with export and import.

## Free Tooltip 0.2.0

- **Options window**: a side list (look, position, units, items and spells, profiles), one column, every control aligned.
- Profiles: a character whose realm the game never gives (seen on this server) keeps its own profile; the Free UI layout could land on a profile shared by such characters.
- **Vendor price** on items, times the stack under the mouse ("Sells for 1g 20s (x5)"), when the game does not show it already.
- **Targeted by**: on a unit, the members of your group who target it, in class colours.
