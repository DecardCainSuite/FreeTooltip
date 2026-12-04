# Free Tooltip — CurseForge

## Fields

- **Project name:** Free Tooltip
- **Summary:** Clearer tooltips: class-coloured names and borders, guild rank, what the unit targets, level by difficulty, item level and IDs, at the cursor if you like.
- **Main category:** Tooltip
- **Extra categories:** Miscellaneous
- **Logo:** `images/FreeTooltip-logo-1024.png` (the 400 px version is there if needed)

## Gallery (title — description)

1. `images/ftip_1.png` — **Free Tooltip** — The game's tooltips, easier to read, in the Free suite's look.
2. `images/ftip_2.png` — **Who is it, who do they target** — Name in class colour, guild line with the rank (green for your own guild), level coloured by difficulty.
3. `images/ftip_3.png` — **Items and spells** — Item level on equipment; item and spell IDs always, with Shift, or never.

The slides have dashed frames waiting for screenshots: see `curseforge/shots/README.md`, then run `python3 curseforge/build_gallery.py` from the repo root.

---

## Description (paste into the Markdown editor)

# Free Tooltip

The game's tooltips, easier to read, in the Free suite's look.

## Look

- Dark background and a thin border; the border takes the player's class colour, or the NPC's reaction (red hostile, yellow neutral, green friendly).
- Background opacity and scale are yours to set.

## Players

- Name in class colour.
- Guild line with the rank ("<Cain> Officer"), green when it is your own guild.
- Level coloured by difficulty.
- What they target: "Target: YOU" stands out in red.

## Items and spells

- Item level on equipment.
- Item and spell IDs: always, while Shift is held, or never.

## Health bar, states and font

- Restyled health bar, Elite / Rare / Boss, AFK / DND / Dead / Ghost / Offline, compact mode.
- "You have N in bags · M in the bank" and stack size on items; item level on weapons and armour only.
- Choose the tooltip font and size.

## Position

Tooltips the game puts in its corner can follow the cursor instead, with adjustable offsets. Hide world tooltips during a fight if you like (Shift still shows them).

Part of the **Free suite**: options open in Free Hub when it is installed.
