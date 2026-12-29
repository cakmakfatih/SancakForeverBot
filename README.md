# SancakForeverBot

Updated **PlayerbotV2** client add-ons for WoW Forever (`1.60`) with full support for two-word character names (`FirstName LastName`).

## Included Add-ons

| Folder | Version | Description |
| --- | --- | --- |
| `ForeverBots` (+ `ForeverBotsLang`) | `1.0.1 Remastered` | Core PlayerbotV2 command window (`/fb`), themes, 11 languages, squad controls, gear, quests, hire & trade helpers. |
| `ForeverBotsPanel` | `2.11.0` | Movable control panel and mini bar (`/fbp`) for group orders, bot management, raid markers, inventory/equipment, macros, and keybinds. |

## What Was Updated

- Full `FirstName LastName` resolution across whisper parsing (`/w`, `/cw`), party/raid unit lookup, target selection, filter matching, raid-icon assignment (`assign`), and trade windows in `ForeverBots`.
- Full `FirstName LastName` unit/roster matching (`UnitOf`, `UnitOfName`) in `ForeverBotsPanel` so 3D models and group unit tokens resolve reliably for two-word names.

## Installation

1. Download the `.zip` files from the [Releases](https://github.com/cakmakfatih/SancakForeverBot/releases) page:
   - **`ForeverBots-1.0.1-remastered.zip`** — contains `ForeverBots` and `ForeverBotsLang`
   - **`ForeverBotsPanel-2.11.0.zip`** — contains `ForeverBotsPanel`
   - Or **`ForeverBots-All-AddOns.zip`** for all folders in a single archive
2. Extract the folders directly into:
   ```text
   <WoW Client>\_forever_\Interface\AddOns\
   ```
   Verify the final folder paths look like:
   - `Interface\AddOns\ForeverBots\ForeverBots.toc`
   - `Interface\AddOns\ForeverBotsLang\ForeverBotsLang.toc`
   - `Interface\AddOns\ForeverBotsPanel\ForeverBotsPanel.toc`
3. Launch the game or run `/reload`. If the AddOns list marks any folder as out of date, enable **Load out of date AddOns**.
4. Open the windows in-game with `/fb` (`ForeverBots`) and `/fbp` (`ForeverBotsPanel`).

## Credits & Upstream

This repository builds directly on upstream PlayerbotV2 add-ons:

- **Karrz** — original `ForeverBots` add-on and [ForeverCore](https://github.com/Karrz1/ForeverCore)
- **Oxide (Tempritscher)** — `ForeverBots 1.0.1 Remastered` and `ForeverBotsPanel v2.11.0` ([Discord](https://discord.gg/QJBM6tR3E4))
- **Tornn** — Russian localization proofreading

## License

Released under **GPL-2.0**, matching upstream `ForeverBots` and `ForeverCore`. See [LICENSE](LICENSE).
