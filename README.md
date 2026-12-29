# SancakForeverBot

Updated **ForeverBotsPanel** (`v2.11.0`) client add-on for **PlayerbotV2** on WoW Forever (`1.60`).

## Features & Updates

- Full **PlayerbotV2** control panel and movable mini bar (`/fbp`): group orders, formations & spacing, tank/raid markers, per-bot controls, macros & keybinds, group quests, inventory/equipment, professions, and a live **Spells** tab.
- **Spells** tab inside `/fbp bots`: displays all active bot spells and active pet spells with exact Spell IDs, real tooltips, search/filter (`All` / `Bot` / `Pet`), one-click cast, right-click pet autocast toggle, and Shift-click ID printing.
- Full two-word character name (`FirstName LastName`) unit and roster matching (`UnitOf`, `UnitOfName`) for 3D models and group lookups.
- Removed the **Alts** tab and header counter so player characters are never summoned as bots.
- Completely standalone — no companion add-on required.

## Installation

1. Download **`ForeverBotsPanel-2.11.0.zip`** from the [Releases](https://github.com/cakmakfatih/SancakForeverBot/releases/latest) page.
2. Extract the `ForeverBotsPanel` folder directly into:
   ```text
   <WoW Client>\_forever_\Interface\AddOns\
   ```
   Verify the final path looks like:
   ```text
   <WoW Client>\_forever_\Interface\AddOns\ForeverBotsPanel\ForeverBotsPanel.toc
   ```
3. Launch the game or run `/reload`. If the AddOns list marks it out of date, enable **Load out of date AddOns**.
4. Type `/fbp` in-game (or click the minimap button) to open the panel.

## Credits & Upstream

This repository builds directly on upstream PlayerbotV2 add-ons:

- **Tempritscher (Oxide)** — `ForeverBotsPanel v2.11.0` ([Discord](https://discord.gg/QJBM6tR3E4))
- **Karrz** — original `ForeverBots` components and [ForeverCore](https://github.com/Karrz1/ForeverCore)

## License

Released under **GPL-2.0**, matching upstream `ForeverBots` and `ForeverCore`. See [LICENSE](LICENSE).
