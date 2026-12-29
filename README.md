<p align="center"><img src="docs/logo.png" width="160" alt="Got Quests? logo"></p>

# Got Quests?

A World of Warcraft: Forever addon that gets you the quests you need from players who already have them. Pick a dungeon, an area, a loop on the map or a route, and it finds other players with the addon, invites them, and shares the quests automatically.

**Download:** [CurseForge](https://www.curseforge.com/wow/addons/got-quests) or [GitHub releases](https://github.com/GloomyAwps/Got-Quests/releases)

## Install by hand

Copy the `GotQuests` folder into `World of Warcraft\_forever_\Interface\AddOns`, then restart the game. Type `/gq` to open it.

## Bugs and ideas

[Open an issue](https://github.com/GloomyAwps/Got-Quests/issues) or leave a comment on CurseForge. The **Feedback** button in the addon writes a short report you can paste in.

## What's in here

| Folder | What it is |
| --- | --- |
| `GotQuests/` | The addon itself, exactly as released |
| `tools/` | Tests, and the scripts that made the quest data and artwork |
| `docs/` | The logo |

The main files in `GotQuests/`:

| File | What it does |
| --- | --- |
| `Net.lua` | Messages between players with the addon |
| `Requester.lua` | Asking for quests, inviting helpers and receiving quests |
| `Helper.lua` | Answering requests, joining and sharing |
| `Layer.lua` | Handling players on different layers |
| `Watch.lua` | Looking for quests in the background |
| `UI.lua`, `Browser.lua`, `Map.lua`, `Route.lua`, `Follow.lua` | The main menu, quest list, map, routes and following them |
| `QuestData.lua`, `QuestText.lua`, `QuestMap.lua`, `Landmarks.lua`, `Needs.lua` | The built-in quest data |

## Tools

You need Python 3 and `pip install -r tools/requirements.txt`.

- `python tools/test.py` runs the addon on a pretend server with several players.
- `python tools/preview.py main` draws a rough picture of a page without the game.
- `python tools/build_quests.py <AddOns folder>`, then `python tools/build_map.py <AddOns folder>` , `python tools/build_landmarks.py <AddOns folder>` and `python tools/build_needs.py <AddOns folder>`, rebuild the quest data. The folder needs Questie and QuestieDB in it.
- `python tools/build_money.py <SavedVariables/GotQuests.lua>` adds the gold rewards collected in the game with `/gq collect` to `QuestMoney.lua`.
- `python tools/build_pieces.py <Reveal.lua>` rebuilds `Pieces.lua` from [OpenMap](https://www.curseforge.com/wow/addons/openmap)'s table of map pieces (MIT license).

## Releasing a version

1. Describe the changes at the top of `CHANGELOG.md`, under a heading with the new version.
2. Put the same version in `GotQuests/GotQuests.toc` and push to `main`.

GitHub then tests the addon and publishes it here and on CurseForge. This needs a `CF_API_KEY` repository secret and the project number as `X-Curse-Project-ID` in the `.toc`.

## License

GNU General Public License, version 3. See [LICENSE](LICENSE).

The quest data is derived from [QuestieDB](https://github.com/Questie/QuestieDB) and [Questie](https://github.com/Questie/Questie), by the Questie team and contributors. Details are in [GotQuests/LICENSE.md](GotQuests/LICENSE.md). Got Quests? is not affiliated with or endorsed by Questie.
