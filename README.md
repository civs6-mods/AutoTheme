# Great Works Auto Theming · AutoTheme

[![Current Steam Workshop subscribers and public rating](https://raw.githubusercontent.com/civs6-mods/.github/main/assets/workshop/AutoTheme.en.svg)](https://steamcommunity.com/sharedfiles/filedetails/?id=3840337211) [![Latest release](https://img.shields.io/github/v/release/civs6-mods/AutoTheme?include_prereleases&sort=date&label=Latest%20release&color=2563a1)](https://github.com/civs6-mods/AutoTheme/releases) [![GitHub downloads](https://img.shields.io/github/downloads-pre/civs6-mods/AutoTheme/total?label=GitHub%20downloads&color=08765f)](https://github.com/civs6-mods/AutoTheme/releases)

[简体中文](README.zh-CN.md) · **English** · [Subscribe on Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3840337211) · [Download 0.3.1](https://github.com/civs6-mods/AutoTheme/releases/download/v0.3.1/AutoTheme-0.3.1.zip)

**Spend less time swapping Great Works in Civilization VI.** Open the Great Works panel and click once: AutoTheme tries to form new themes, then arranges the rest of the collection you already own.

- **Keep existing themes** while looking for new themed combinations.
- Arrange art, artifacts, relics, writing, music and corporation products across legal slots.
- Follow progress in the panel; click Stop or close the window to stop arranging.

**0.3.1 · Single-player and multiplayer (beta).** No Harmony in Diversity requirement. Controls support English and Simplified Chinese. For multiplayer, all players need the same mod version; each player arranges their own collection.

> If AutoTheme saves you time arranging Great Works, a **⭐ Star** at the top right of this page is a simple way to support the open-source project. Thank you!

## See the difference

In this gameplay demo, the **same 24 Great Works went from one themed building to five in three swaps**. The result depends on the works and legal slots in your game.

| Before · 1 themed building | After · 5 themed buildings |
| --- | --- |
| ![Before: 24 Great Works and one themed building](workshop/gallery/01-before.jpg) | ![After: the same 24 Great Works and five themed buildings](workshop/gallery/02-after.jpg) |

[Watch the 28-second gameplay demo on YouTube](https://www.youtube.com/watch?v=miwl-MJ0upk): manual rearrangement → one click → before and after.

## Installation & use

Subscribe on Steam and enable **Great Works Auto Theming** in Additional Content → Mods. During your turn, open Great Works and click Theme Great Works. For multiplayer, have all players update to the same version before starting or joining a game; see [multiplayer use](docs/MULTIPLAYER.md).

For manual installation, download [AutoTheme-0.3.1.zip](https://github.com/civs6-mods/AutoTheme/releases/download/v0.3.1/AutoTheme-0.3.1.zip). Exit the game, extract the ZIP, and copy its `AutoTheme` folder into your Civilization VI `Mods` directory. The manifest should be at `Mods/AutoTheme/AutoTheme.modinfo`. If installing from a source checkout, copy `mod/` to the same destination.

Great Work theming is part of base Civilization VI. AutoTheme does not require Harmony in Diversity; it uses the works, buildings and slot rules in the current game and can also be used alongside HD.

## Kristina and automatic theming

When playing as Kristina, one click can now fill buildings and wonders that theme automatically. An Art Museum can hold three works by the same artist, and Oxford University can theme with two works of Writing. This also applies to other abilities that grant automatic theming through the game.

<details>
<summary>How arranging works</summary>

AutoTheme respects existing themes, art cooldowns, archaeological transfer constraints and legal slot types. It uses native move requests one at a time and waits for the actual slot contents before continuing. Stopping waits for the pending exchange; completed exchanges are retained. Planning uses a bounded heuristic, so a globally optimal arrangement is not guaranteed. See [detailed rules](docs/BEHAVIOR.zh-CN.md) and [multiplayer use](docs/MULTIPLAYER.md).

</details>

<details>
<summary>Development, verification and packaging</summary>

## Development

The [source comparison and code review](docs/MULTIPLAYER_CODE_REVIEW.zh-CN.md) covers Great Works Viewer, CQUI/Better Trade Screen, Multiplayer Helper and the native UI. Verification details are kept in the [technical records](docs/VERIFICATION.md).

```sh
python scripts/verify.py
npm ci
python scripts/test.py
python scripts/package.py
```

`mod/` contains installable Lua/XML; `tests/` contains offline regressions; `workshop/` contains the public release's cover, bilingual descriptions and gameplay images. The ZIP is written to `dist/AutoTheme-0.3.1.zip`. See [detailed rules](docs/BEHAVIOR.zh-CN.md) and [verification records](docs/VERIFICATION.md) for implementation and testing details.

</details>

## Contributing & license

Use [Issues](https://github.com/civs6-mods/AutoTheme/issues) for bug reports and feature suggestions. Include game version, DLC, enabled mods, reproduction steps and relevant `Lua.log` or `Modding.log` errors. Pull requests for translations, tests and Lua/UI improvements are welcome.

Original project code is [MIT licensed](LICENSE). Civilization VI screenshots and game content remain the property of their respective rights holders. Demo music has its own attribution license; see [music credits](docs/MUSIC-CREDIT.txt). This is not an official Firaxis, 2K, Aspyr or HD release.
