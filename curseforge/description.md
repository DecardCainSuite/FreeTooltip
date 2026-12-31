# Free Tooltip — CurseForge

## Fields

- **Project name:** Free Tooltip
- **Summary:** Clearer tooltips: class-coloured names and borders, guild rank, what the unit targets, level by difficulty, item level and IDs, at the cursor if you like.
- **Main category:** Tooltip
- **Extra categories:** Miscellaneous
- **Logo:** `images/FreeTooltip-logo-1024.png` (the 400 px version is there if needed)

## Gallery (title — description)

1. `images/ftip_1.png` — **Free Tooltip** — The game's tooltips, easier to read, in the Free suite's look.
2. `images/ftip_2.png` — **Items and spells** — Item level on equipment; item and spell IDs always, with Shift, or never.

The slides have dashed frames waiting for screenshots: see `curseforge/shots/README.md`, then run `python3 curseforge/build_gallery.py` from the repo root.

---

## Description (paste into the Markdown editor)

# Free Tooltip

![Tooltip of an undead rogue who is targeting you](https://raw.githubusercontent.com/DecardCainSuite/FreeTooltip/main/curseforge/page/player.webp)

Who is this player, what guild are they in, and are they looking at me? Free Tooltip answers that in the game's own tooltip.

## Players

- The name and the border take the class colour, so you know the class before you read anything.
- The guild comes with their rank in it.
- The last line says who they are targeting. When it's you, it says **YOU** in red.
- In a group, you also see who else is on the same target.
- AFK, busy, dead, ghost or offline is written next to the name.

The PvP and faction lines are hidden to save space. You can bring them back.

## Monsters and NPCs

![Tooltip of an elite Scarlet Warder](https://raw.githubusercontent.com/DecardCainSuite/FreeTooltip/main/curseforge/page/npc.webp)

A red border means it will attack you, yellow means it won't unless you do, green is a friend. The level has the same colour as in the rest of the game, followed by Elite, Rare or Boss. The health bar below shows the percentage.

## Items

![Tooltip of a weapon with its item level and count](https://raw.githubusercontent.com/DecardCainSuite/FreeTooltip/main/curseforge/page/item.webp)

You get the item level on weapons and armour, how many you own in your bags and bank, the stack size, and what a vendor pays for the whole stack.

Hold Shift to add the item or spell ID, handy for macros and bug reports.

## Where it shows

Next to your cursor, or in the game's corner if you prefer. If tooltips get in the way during fights, hide them in combat: holding Shift still brings them up.

Font, text size, scale and background are in `/ftip`.

## What's new

**0.5.4**

- The level has the same colour as in the game

**0.5.2**

- Player tooltips are complete in battlegrounds, where the game can hide the class

**0.5.0**

- PvP rank on players (off by default)

---

Found a bug, or something missing? Tell me in the comments or on [GitHub](https://github.com/DecardCainSuite/FreeTooltip/issues).


## Support my work

I make these addons on my own and they are free. If they are useful to you and you want to help, thank you!

[![Ko-fi](https://raw.githubusercontent.com/DecardCainSuite/FreeHub/main/curseforge/page/kofi.png)](https://ko-fi.com/decardcain)[![PayPal](https://raw.githubusercontent.com/DecardCainSuite/FreeHub/main/curseforge/page/paypal.png)](https://paypal.me/flocautank)
