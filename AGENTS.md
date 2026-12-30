# pulp-fight: agent guide

Pulp Fight, a free, non-commercial game inspired by pulp noir magazines. It
starts as a fighting game on the IKEMEN GO engine and will grow other genres:
mini-games, platformer levels, text adventures. README.md has the vision, the
culture and the legal side. This file has the flows.

## jaime universe

Four repos, one project: jaime.stream, a personal studio and showcase for AI
used for creative work.

| Repo | What it is | Real clone (Marco's machine) |
| --- | --- | --- |
| `jaime` | The site, jaime.stream, and the research notes | `/c/Users/marco/pub/jaime` |
| `jaime-games` | The games site, games.jaime.stream. It serves Pulp Fight's web version | `/c/Users/marco/pub/jaime-games` |
| `boterie` | The art studio: it draws our fighters, stages, screens and music | `/c/Users/marco/pub/boterie` |
| `pulp-fight` | This repo: engine, game, scripts and desktop releases | `/c/Users/marco/pub/pulp-fight` |

The one roadmap is `jaime/docs/04-roadmap/index.md`. Tasks are on the Trello
board "jaime.stream".

## What is where

| Path | What |
| --- | --- |
| `src/`, `build/`, `third_party/`, `go.mod` | The engine: IKEMEN GO 1.0.0, fiiight's browser port, and our changes |
| `data/`, `external/`, `font/` | IKEMEN's own copies, for engine work. The game doesn't use them |
| `game/` | **The game. This is the folder you play from** |
| `roster.toml` | The list of characters, stages and songs: author, stage, desktop or web |
| `scripts/pulp.py` | Every command below |
| `game-files.json` | The large files (sprites, sounds, videos, libraries): size and checksum |
| `engine-files.json` | IKEMEN's files as they were shipped, so ours can be told apart |
| `dist/` | What the commands build. Not in git |

- **One repo, one branch, `main`.** Use a short-lived branch for risky work, such as
  an IKEMEN update.
- **Not a GitHub fork, on purpose.** It has IKEMEN's full history, so its changes
  can still be merged. The `upstream` remote is only for fetching: never push
  to it.
- **Large files are never in git**: see "Large files".
- **Edit `roster.toml`, not what is written from it**: `[Characters]` and
  `[ExtraStages]` in `game/data/select.def`, the size of the selection grid,
  the `bgmusic` line of each stage, and `game/CREDITS.txt`.
- **Files under `game/` keep their exact bytes** (`.gitattributes`). Many are
  Latin-1 or Shift-JIS: don't convert them to UTF-8.

## Large files

Sprites, sounds, songs, films and libraries. Decided by Marco on 2026-12-29.

| What | Home | Public |
| --- | --- | --- |
| Everything the desktop game loads | R2, `jaime-games-media`, under `pulp-fight-files/objects/<sha256>`, listed in `game-files.json` | yes |
| The desktop release | one zip per version on GitHub Releases | yes |
| The web version's files | R2, `jaime-games-media`, under `pulp-fight/<version>/` | yes |
| Published films that no game loads | R2, `jaime-games-media`, under `films/<film>/` | yes |
| Long story films | YouTube, the Pulp Fighter channel (`@pulpfighter-jaime-stream`) | once Marco publishes them |
| Films still being decided | `game/video/drafts/`, on Marco's computer only | no |

- **Git holds text and lists**, because it would keep every old version of a large
  file. A fresh clone gets the files with `python scripts/pulp.py files get`.
- **Upload first, then commit**: `files push`, then `game-files.json` with the
  change. Otherwise the repo lists files nobody can download.
- **The bucket is public. Ask Marco before every upload.**
- **Moving a film out of `game/video/drafts/` means it ships.** Marco decides which.
- **The game holds only the films it plays.** Longer ones go on YouTube, uploaded as
  private with the `youtube` MCP. The rules are in boterie's AGENTS.md, "YouTube".
- R2's free 10 GB are for the whole Cloudflare account, boterie's archive and
  studio included. Tell Marco before an upload would pass it.

## Rules

- **Always credit authors.** Every entry in `roster.toml` needs an `author`, and the
  commands stop without one. If you can't confirm who made something, leave it
  out: a wrong credit is worse than none. Keep the original readmes.
- **The game is free and non-commercial.** Nearly every author asks for that.
- **No soundtrack recordings** from other games. Use our own music, or music whose
  licence allows sharing, with credit.
- **Both releases are manual**, and Marco plays the game before either one.

## Set up a clone

Needs Python 3.11 or newer; Go for the browser engine; Windows to play the desktop
version.

```sh
git clone https://github.com/MarcoAAlmeida/pulp-fight.git
cd pulp-fight
git remote add upstream https://github.com/ikemen-engine/Ikemen-GO.git
python scripts/pulp.py files get     # the large files, about 600 MB
python scripts/pulp.py play
```

## Play locally

`python scripts/pulp.py play` updates the menus and starts `game/Ikemen_GO.exe`. You
can also open the program directly. Settings and saves go to `game/save/`, which is
not in git.

The desktop program is IKEMEN's official 1.0.0 build, not one of ours: so far, all
our engine changes are for the browser. **A change in `src/` does not reach the
desktop version** until we build our own `.exe`; BUILDING.md says how (MSYS2, and
FFmpeg is built too).

## Add a character, stage or song

1. Put the files in `game/chars/<folder>/`, `game/stages/` or `game/sound/`.
2. Add it to `roster.toml`, with its author. Read its readme first, for the author's
   conditions and everyone they thank.
3. `python scripts/pulp.py play`, and try it: a fight, a win, a loss.
4. `python scripts/pulp.py files push` (needs a Cloudflare login; ask Marco first), then commit.

Which version it goes to:

| In `roster.toml` | Desktop | Web |
| --- | --- | --- |
| nothing, the default | yes | no |
| `web = true` | yes | yes |
| `web = true` and `desktop = false` | no | yes |

- `python scripts/pulp.py` stops if a folder in `game/` isn't in the list, or if a
  character's stage isn't in the same version. `web_stage` gives a character
  another stage on the web.
- The web version is for characters we develop, with few stages and songs.
- To try something without releasing it, set `desktop = false` and leave `web` out.
  It then needs to be chosen on the command line:
  `Ikemen_GO.exe -p1 chars/<folder>/<folder>.def -p2 chars/King/King.def -s stages/kfm.def`.
- A new character may use spelling the engine no longer accepts; it then stops with
  the file and line.

### From boterie

Boterie draws the pictures and builds the sprite files (`.sff`). Finished files go
straight into `game/chars/<folder>/`, and from then on this repo has the current
version. The story issues are in `game/data/story/`; on the web, an issue shows only
if both its fighters are there.

## Take changes from IKEMEN

Prefer whole releases. `develop` is unfinished work.

```sh
git fetch upstream --tags
git switch -c ikemen-1.1.0
git merge v1.1.0
```

1. Fix the conflicts. Our side: `README.md`, `.github` (we removed theirs), the
   browser files (`src/*_js.go`, `src/*webgl2*`, `build/wasm/`), and the commits
   listed by `git log --oneline v1.0.0..main -- src`.
2. `python scripts/pulp.py wasm`. If it doesn't compile, IKEMEN has usually added
   something to a desktop file that its `_js.go` twin needs too.
3. Download the official Windows zip, check it against `SHA256SUMS.txt`, then
   `python scripts/pulp.py engine <zip>`. It replaces the program and IKEMEN's own
   files in `game/`, and lists those we changed, for you to compare by hand.
4. Play both versions. Then merge the branch into `main`.

For a single fix, use `git cherry-pick -x <commit>`. The more our engine changes, the
more we will do this and the less we will merge.

Don't push IKEMEN's tags here: our tags are the game's versions.

To offer a fix to IKEMEN, start a clean branch from `upstream/develop` in a separate
fork, without anything from `game/`.

## Release the desktop version

The zip has everything on the desktop list, films included, so the game plays
offline. The command stops if a large file is missing.

1. `python scripts/pulp.py files check` finds nothing to push, and everything is
   committed and pushed.
2. `python scripts/pulp.py desktop 0.2.0` writes
   `dist/Pulp-Fight-v0.2.0-windows.zip`.
3. Unpack it in an empty folder and play it there.
4. Publish. The tag records which commit the zip came from:

```sh
gh release create v0.2.0 dist/Pulp-Fight-v0.2.0-windows.zip \
  --repo MarcoAAlmeida/pulp-fight --target main --title "Pulp Fight 0.2.0" --notes "..."
```

Zips go in Releases, never in git. Each one can be up to 2 GB. Old releases stay up.

## Release the web version

It has its own schedule and version number, apart from the desktop's. **Until Marco
closes the desktop version (planned for Friday 2027-01-01), don't mark, build or
test anything for the web.** After that, the desktop's contents are trimmed for it.

The page belongs to `jaime-games` (`games/pulp-fight/`); the engine and the pack are
made here.

1. `python scripts/pulp.py wasm`, if `src/` changed, and
   `python scripts/pulp.py web`. Both write to `dist/web/`.
2. The page has its own copy of `wasm_exec.js`, which must come from the same Go
   version as the engine: compare `dist/web-build/wasm_exec.js` with
   `games/pulp-fight/public/wasm_exec.js`.
3. In `jaime-games`, raise `"media"` in `games/pulp-fight/game.json`. A published
   version never changes.
4. Test locally: `node scripts/media.ts pulp-fight ../pulp-fight/dist/web --local`,
   `npm run build`, then
   `node node_modules/wrangler/bin/wrangler.js dev --port 3108` and open
   `http://localhost:3108/pulp-fight/`. `nuxt dev` doesn't read the local bucket.
5. Upload: the same `media.ts` command without `--local`.
6. Commit `game.json` and `media.json`, and push. The push deploys the site.

- **Keep downloads as small as possible**: only what a player needs to start, and
  the rest when it is used. Today it is one pack of about 180 MB, and players
  download all of it again with each new version, even for one song. Splitting it
  is the first web task.
- The page's `fs-shim.js` and `touch.js` are our versions of the ones in
  `build/wasm/`.

## Commits

Past tense, one of three types: `feat:` (new or changed behavior, tested locally),
`fix:` (a correction to behavior), `chore:` (anything else).
