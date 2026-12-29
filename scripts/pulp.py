"""Pulp Fight's commands. Run from anywhere: python scripts/pulp.py <command>

  update          write the selection screen, stage music, credits screen and CREDITS.txt from roster.toml
  play            update, then start the desktop game
  wasm            compile the browser engine into dist/web/ (needs Go)
  web             update, then pack the browser version into dist/web/
  desktop <ver>   update, then make dist/Pulp-Fight-v<ver>-windows.zip
  files check     compare the large files with game-files.json
  files push      upload new large files to the bucket and rewrite game-files.json (needs a Cloudflare login)
  files get       download the large files this clone is missing
  engine <zip>    take IKEMEN's files from an official Windows release zip; ours are never overwritten

The flows are explained in AGENTS.md.
"""
import concurrent.futures
import gzip
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tomllib
import urllib.request
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
GAME, DIST = ROOT / "game", ROOT / "dist"
FILES, ENGINE_FILES = ROOT / "game-files.json", ROOT / "engine-files.json"
LARGE = {".sff", ".snd", ".mp3", ".ogg", ".webm", ".glb", ".dll", ".exe"}
LOCAL = ("save/", "video/drafts/")  # only on this computer: not in git, the bucket or a release
BUCKET, PREFIX = "jaime-games-media", "pulp-fight-files/objects"
SITE = "https://games.jaime.stream/media"
SONG = "sound/{}"
# The desktop menu has more modes than a browser can offer: no network play, no way out of the program.
WEB_MENU_OUT = r"menuversus\.menunetwork|server|exit"


def load(path):
    return path.read_bytes().decode("latin-1")


def save(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(text.encode("latin-1"))


def put(text, key, value):
    """Changes one setting that must exist exactly once."""
    text, n = re.subn(rf"(?m)^({re.escape(key)}[ \t]*=)[^;\r\n]*", lambda m: f"{m[1]} {value} ", text)
    if n != 1:
        sys.exit(f"{key}: found {n} times")
    return text


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


# ---- the list ---------------------------------------------------------------

def roster():
    r = tomllib.loads((ROOT / "roster.toml").read_text("utf-8"))
    problems = []
    for kind in ("character", "stage", "song"):
        for e in r[kind]:
            label = f"{kind} {e.get('name') or e.get('file') or e.get('folder')}"
            if not e.get("author", "").strip():
                problems.append(f"{label}: no author")
            e.setdefault("desktop", True)
            e.setdefault("web", False)
    stages, songs = {s["file"]: s for s in r["stage"]}, {s["file"] for s in r["song"]}
    if sum(bool(s.get("default")) for s in r["song"]) != 1:
        problems.append("exactly one song must be the default")
    named = [k for s in r["song"] for k in s.get("screens", [])]
    problems += [f"song screens: {k} is not one of {', '.join(SCREENS)}" for k in sorted(set(named) - set(SCREENS))]
    problems += [f"song screens: {k} has more than one song" for k in SCREENS if named.count(k) > 1]
    for c in r["character"]:
        c.setdefault("file", f"{c['folder']}.def")
        if not (GAME / "chars" / c["folder"] / c["file"]).is_file():
            problems.append(f"character {c['name']}: game/chars/{c['folder']}/{c['file']} is missing")
        for version, key in (("desktop", "stage"), ("web", "web_stage")):
            if c[version]:
                s = c.get(key, c["stage"])
                if s not in stages:
                    problems.append(f"character {c['name']}: stage {s} is not in the list")
                elif not stages[s][version]:
                    problems.append(f"character {c['name']}: stage {s} is not in the {version} version")
    for s in r["stage"]:
        if not (GAME / "stages" / f"{s['file']}.def").is_file():
            problems.append(f"stage {s['name']}: game/stages/{s['file']}.def is missing")
        if s.get("music", next(iter(songs))) not in songs:
            problems.append(f"stage {s['name']}: song {s['music']} is not in the list")
    for s in songs:
        if not (GAME / "sound" / s).is_file():
            problems.append(f"song {s}: game/sound/{s} is missing")
    listed = {c["folder"] for c in r["character"]}
    problems += [f"game/chars/{d.name} is not in the list" for d in (GAME / "chars").iterdir() if d.is_dir() and d.name not in listed]
    problems += [f"game/stages/{p.name} is not in the list" for p in (GAME / "stages").glob("*.def") if p.stem not in stages]
    problems += [f"game/sound/{p.name} is not in the list" for p in (GAME / "sound").iterdir() if p.is_file() and p.name not in songs]
    if problems:
        sys.exit("roster.toml:\n  " + "\n  ".join(problems))
    return r


def chosen(r, version):
    return {kind: [e for e in r[kind] if e[version]] for kind in ("character", "stage", "song")}


def default_song(r):
    return SONG.format(next(s["file"] for s in r["song"] if s.get("default")))


def select_def(text, r, version):
    """The selection screen's characters and stages, and how long arcade mode is."""
    text = text.replace("\r\n", "\n")
    lines = []
    for c in r["character"]:
        stage = c.get("web_stage", c["stage"]) if version == "web" else c["stage"]
        lines.append(", ".join([f"{c['folder']}/{c['file']}", f"stages/{stage}.def", *([c["options"]] if c.get("options") else [])]))
    a, b = text.index("\n[Characters]") + 1, text.index("\n[ExtraStages]") + 1
    text = text[:a] + "[Characters]\n; written from roster.toml by scripts/pulp.py\n" + "\n".join(lines) + "\nrandomselect\n\n" + text[b:]
    a = text.index("\n[ExtraStages]") + 1
    b = text.index("\n[Options]", a)
    extra = [f"stages/{s['file']}.def" for s in r["stage"] if s.get("menu")]
    text = text[:a] + "[ExtraStages]\n" + "\n".join(extra) + "\n" + text[b:]
    opponents = sum("order=0" not in c.get("options", "") for c in r["character"])
    return put(text, "arcade.maxmatches", f"{max(2, opponents - 1)},0,0,0,0,0,0,0,0,0")


def grid(text, count):
    """Squares for every character and the random one, centred between the two portraits."""
    columns = min(4, count + 1)
    rows = -(-(count + 1) // columns)
    a = text.index("[Select Info]")
    b = text.index("\n[", a)
    part = text[a:b]
    part = put(part, "rows", rows)
    part = put(part, "columns", columns)
    part = put(part, "pos", f"{640 - (columns * 84 - 8) // 2},{max(96, 336 - rows * 48)}")
    part = put(part, "p2.cursor.startcell", f"0,{min(3, columns - 1)}")
    return text[:a] + part + text[b:]


SCREENS = ("title", "select", "vs", "victory", "continue")


def screen_song(r, screen):
    """The screen's own song, if this version has one"""
    return next((SONG.format(s["file"]) for s in r["song"] if screen in s.get("screens", [])), None) or default_song(r)


def motif_music(text, r):
    for k in SCREENS:
        text = put(text, f"{k}.bgm", screen_song(r, k))
    return text


def stage_music(text, song):
    return re.sub(r"(?mi)^([ \t]*bgmusic[ \t]*=)[^;\r\n]*", lambda m: f"{m[1]} {song}", text)


def credits_text(r, version):
    out = ["PULP FIGHT", "", "A free, non-commercial fan game. It may not be sold or used to make money.",
           "https://github.com/MarcoAAlmeida/pulp-fight", "", "Thank you to everyone below. Their work is theirs; the readme each of them wrote",
           "is in the character's folder." if version == "desktop" else "is in the source repository.", ""]
    for kind, title in (("character", "CHARACTERS"), ("stage", "STAGES"), ("song", "MUSIC")):
        out += [title, ""]
        for e in r[kind]:
            line = f"  {e['name']}: {e['author']}"
            if e.get("based_on"):
                line += f". Based on {e['based_on']}"
            if e.get("from"):
                line += f". From a game by {e['from']}"
            if e.get("note"):
                line += f". {e['note']}"
            out.append(line)
        out.append("")
    out += ["ENGINE", "",
            "  IKEMEN GO, by the Ikemen team (MIT licence): https://github.com/ikemen-engine/Ikemen-GO",
            "  Menus, life bars and fonts of the screenpack: Ohmga Shironeko, SuperFromND, President Devon,",
            "  Rurouni, Elecbyte and others; see LICENSES.txt",
            "  Compatible with M.U.G.E.N, the engine by Elecbyte that started all this",
            "  Browser port: fiiight, by mathmati (MIT licence): https://github.com/mathmati/fiiight",
            "  Menus in Electrorocket, by Neale Davidson (Pixel Sagas, https://www.pixelsagas.com; free for non-commercial use)",
            "  Titles in Alfa Slab One, by JM Sole, and text in Open Sans, by Steve Matteson (SIL Open Font License and Apache License)", "",
            "Street Fighter, Capcom vs. SNK and their characters belong to Capcom; The King of Fighters,",
            "Fatal Fury, Art of Fighting and theirs to SNK; Blair Dame and Garnet Sky to Arika.",
            "This game is not made or approved by any of them.", ""]
    return "\n".join(out)


def credits_screen(r):
    """The game's credits as a screen that scrolls up: ours from the list, then the engine's team, from credits-ikemen.def"""
    rows, y = [], 60  # font, size, colour, text, height

    def add(font, size, colour, text, space):
        nonlocal y
        rows.append((font, size, colour, text.replace('"', "'"), y))
        y += space

    red, ink, soft = "150,30,25", "35,28,24", "120,100,80"
    add(1, 1.3, red, "PULP FIGHT", 70)
    add(2, 0.8, ink, "A free, non-commercial fan game. Thank you to everyone here.", 130)
    for kind, title in (("song", "MUSIC"), ("character", "CHARACTERS"), ("stage", "STAGES")):
        add(1, 0.8, red, title, 72)
        for e in r[kind]:
            add(2, 1.0, ink, e["name"], 38)
            more = [e["author"]] + [f"{word} {e[k]}" for k, word in (("based_on", "Based on"), ("from", "From a game by")) if e.get(k)]
            note = re.sub(r"\s*\([^)]*\)|,?\s*https?://\S+", "", e.get("note", ""))  # addresses are in CREDITS.txt
            for line in (*more, *([note] if note else [])):
                add(2, 0.68, soft, line, 30)
            y += 26
        y += 60
    add(1, 0.8, red, "ENGINE: IKEMEN GO", 72)
    team = re.findall(r'(?m)^layer\d+\.text = "([^"\\]+)"', (GAME / "data/ikemen1/credits-ikemen.def").read_text("utf-8"))
    for name in team:
        heading = name.isupper() and name != "KUNG FU MAN"
        y += 24 if heading else 0
        add(2, 0.68 if heading else 0.9, soft if heading else ink, name, 34 if heading else 38)
    y += 60
    for line in ("Browser port: fiiight, by mathmati", "Menus in Electrorocket, by Neale Davidson (Pixel Sagas)", "Titles in Alfa Slab One, by JM Sole. Text in Open Sans, by Steve Matteson",
                 "Characters and names from other games belong to Capcom, SNK and Arika.", "This game is not made or approved by them."):
        add(2, 0.68, soft, line, 32)
    speed = 1.5
    out = ["; written from roster.toml by scripts/pulp.py", "[Info]", "localcoord = 1280,720", "", "[SceneDef]", "font1 = PulpTitle.def", "font2 = PulpText.def", "",
           "[Scene 0]", "fadein.time = 20", "fadeout.time = 40", "clearcolor = 235,222,190", f"end.time = {round((y + 720) / speed)}", f"bgm = {screen_song(r, 'title')}"]
    for i, (font, size, colour, text, at) in enumerate(rows):
        out += [f"layer{i}.font = {font},0,0,{colour}", f"layer{i}.offset = 640,{720 + at}", f"layer{i}.velocity = 0,-{speed}",
                f"layer{i}.scale = {size},{size}", f'layer{i}.text = "{text}"', f"layer{i}.textdelay = 0"]
    return "\n".join(out) + "\n"


def update():
    r = roster()
    d = chosen(r, "desktop")
    p = GAME / "data/select.def"
    save(p, select_def(load(p), d, "desktop"))
    p = GAME / "data/ikemen1/system.def"
    save(p, motif_music(grid(load(p), len(d["character"])), d))
    for s in r["stage"]:
        p = GAME / "stages" / f"{s['file']}.def"
        save(p, stage_music(load(p), SONG.format(s["music"]) if s.get("music") else default_song(r)))
    (GAME / "CREDITS.txt").write_text(credits_text(d, "desktop"), "utf-8", newline="\r\n")
    (GAME / "data/ikemen1/credits.def").write_text(credits_screen(d), "utf-8", newline="\n")
    config = GAME / "save/config.ini"
    if not config.exists():  # the engine adds every other setting at the first start
        save(config, fresh_config(80))
    print(f"desktop: {len(d['character'])} characters, {len(d['stage'])} stages, {len(d['song'])} songs")
    return r


def fresh_config(volume, extra=""):
    return f"[Config]\r\nFirstRun = 0\r\nWindowTitle = Pulp Fight\r\n\r\n[Sound]\r\nMasterVolume = {volume}\r\n{extra}"


# ---- the two versions -------------------------------------------------------

def left_out(r, version):
    """Characters, stages and songs that are in game/ but not in this version, as path prefixes."""
    out = [f"chars/{c['folder']}/" for c in r["character"] if not c[version]]
    kept = set()
    for s in r["stage"]:
        if s[version]:
            kept |= stage_files(s["file"])
    out += [f for s in r["stage"] if not s[version] for f in stage_files(s["file"]) - kept]
    return tuple(out + [SONG.format(s["file"]) for s in r["song"] if not s[version]])


def stage_files(name):
    text = load(GAME / "stages" / f"{name}.def")
    out = {f"stages/{name}.def", f"stages/{name}/"}
    for m in re.finditer(r"(?mi)^[ \t]*(?:spr|model)[ \t]*=[ \t]*([^;\r\n]+)", text):
        for p in (GAME / "stages" / m[1].strip(), GAME / m[1].strip()):
            if p.is_file():
                out.add(p.relative_to(GAME).as_posix())
    return out


def pack_files(r, version):
    out = left_out(r, version)
    for p in sorted(GAME.rglob("*")):
        name = p.relative_to(GAME).as_posix()
        if p.is_file() and not name.startswith(LOCAL) and not name.startswith(out) and p.suffix.lower() not in (".log", ".dmp"):
            yield name, p


def write_zip(path, files, top=""):
    path.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED, compresslevel=6) as z:
        for name, f in sorted(files.items()):
            z.writestr(top + name, f if isinstance(f, bytes) else f.read_bytes(), zipfile.ZIP_DEFLATED)
    print(f"{path.relative_to(ROOT)}: {len(files)} files, {path.stat().st_size / 1e6:.0f} MB")


def desktop(version):
    if not re.fullmatch(r"\d+\.\d+\.\d+", version):
        sys.exit("the version looks like 0.1.0")
    missing = [n for n in json.loads(FILES.read_text("utf-8")) if not (GAME / n).is_file()]
    if missing:
        sys.exit("large files are missing here (python scripts/pulp.py files get):\n  " + "\n  ".join(missing))
    r = update()
    files = dict(pack_files(r, "desktop"))
    files["save/config.ini"] = fresh_config(80).encode()
    readme = (ROOT / "scripts/README-desktop.txt").read_text("utf-8").replace("{version}", version)
    files["README.txt"] = readme.replace("\n", "\r\n").encode("utf-8")
    write_zip(DIST / f"Pulp-Fight-v{version}-windows.zip", files, "Pulp-Fight/")


def go_env():
    env = {k: v for k, v in os.environ.items() if k.upper() != "GOROOT"}  # a wrong GOROOT breaks the build, and Go finds its own
    env.update(GOEXPERIMENT="arenas", CGO_ENABLED="0", GOOS="js", GOARCH="wasm")
    env.setdefault("GOPROXY", "https://proxy.golang.org,direct")
    return env


def commit():
    return subprocess.run(["git", "rev-parse", "--short", "HEAD"], cwd=ROOT, capture_output=True, text=True, check=True).stdout.strip()


def wasm():
    out = DIST / "web-build/ikemen.wasm"
    out.parent.mkdir(parents=True, exist_ok=True)
    env = go_env()
    subprocess.run(["go", "build", "-trimpath", "-ldflags", f"-s -w -X main.Version=pulp-fight-{commit()}", "-o", str(out), "./src"], cwd=ROOT, env=env, check=True)
    (DIST / "web").mkdir(exist_ok=True)
    (DIST / "web/ikemen.wasm.gz").write_bytes(gzip.compress(out.read_bytes(), 9, mtime=0))
    root = subprocess.run(["go", "env", "GOROOT"], env=env, capture_output=True, text=True, check=True).stdout.strip()
    shutil.copy2(Path(root) / "lib/wasm/wasm_exec.js", DIST / "web-build/wasm_exec.js")
    print(f"dist/web/ikemen.wasm.gz: {(DIST / 'web/ikemen.wasm.gz').stat().st_size / 1e6:.0f} MB")
    print("dist/web-build/wasm_exec.js must be the same as games/pulp-fight/public/wasm_exec.js in jaime-games")


def web():
    r = update()
    w = chosen(r, "web")
    folders = {c["folder"].lower() for c in w["character"]}
    files = {n: p for n, p in pack_files(r, "web")
             if not n.startswith("lib/") and not n.lower().endswith((".exe", ".spv", ".ico", ".psd")) and "/icon-src/" not in n}
    files["data/select.def"] = select_def(load(GAME / "data/select.def"), w, "web").encode("latin-1")

    s = motif_music(grid(load(GAME / "data/ikemen1/system.def"), len(w["character"])), w)
    s = re.sub(r"(?m)^(logo\.storyboard[ \t]*=)[^;\r\n]*", r"\1 ", s)  # the page's own cover is the opening
    s = re.sub(rf"(?m)^menu\.itemname\.(?:{WEB_MENU_OUT})[\w.]*[ \t]*=[^\n]*\n", "", s)
    files["data/ikemen1/system.def"] = s.encode("latin-1")

    # only the story issues whose fighters are here, with the films they show
    films, shown = set(), set()
    for p in (GAME / "data/story").glob("story-*.lua"):
        kept = []
        for line in p.read_text("utf-8").splitlines():
            who = [m.split("/")[0].lower() for m in re.findall(r'\bp[12] = "([^"]+)"', line)]
            film = re.search(r'film = "([^"]+)"', line)
            if film:
                films.add(film[1])
            if who and not set(who) <= folders:
                continue
            if film:
                shown.add(film[1])
            kept.append(line)
        files[f"data/story/{p.name}"] = ("\n".join(kept) + "\n").encode("utf-8")
    for film in films - shown:
        video = re.search(r"(?m)^path = (\S+)", (GAME / film).read_text("utf-8"))[1]
        files.pop(film, None)
        files.pop(f"video/{video}", None)

    files["CREDITS.txt"] = credits_text(w, "web").encode("utf-8")
    files["data/ikemen1/credits.def"] = credits_screen(w).encode("utf-8")
    # music off until the player turns it up in OPTIONS
    files["save/config.ini"] = fresh_config(80, "BGMVolume = 0\r\n").encode()
    write_zip(DIST / "web/content.zip", files)
    print("web:", ", ".join(c["name"] for c in w["character"]))
    if not (DIST / "web/ikemen.wasm.gz").exists():
        print("the engine is not compiled yet: python scripts/pulp.py wasm")


# ---- large files ------------------------------------------------------------

def large():
    return {p.relative_to(GAME).as_posix(): p for p in sorted(GAME.rglob("*"))
            if p.is_file() and p.suffix.lower() in LARGE and not p.relative_to(GAME).as_posix().startswith(LOCAL)}


def files(action):
    listed = json.loads(FILES.read_text("utf-8")) if FILES.exists() else {}
    if action == "get":
        missing = {n: f for n, f in listed.items() if not (GAME / n).exists()}

        def get(item):
            name, f = item
            # a plain "Python-urllib" is refused by Cloudflare
            request = urllib.request.Request(f"{SITE}/{PREFIX}/{f['sha256']}", headers={"User-Agent": "pulp-fight"})
            with urllib.request.urlopen(request) as res:
                data = res.read()
            if hashlib.sha256(data).hexdigest() != f["sha256"]:
                raise ValueError(f"{name}: the download is damaged")
            (GAME / name).parent.mkdir(parents=True, exist_ok=True)
            (GAME / name).write_bytes(data)
            print(name)
        with concurrent.futures.ThreadPoolExecutor(6) as pool:
            list(pool.map(get, missing.items()))
        return print(f"{len(missing)} files downloaded")

    now = {n: {"bytes": p.stat().st_size, "sha256": sha(p)} for n, p in large().items()}
    changed = sorted(n for n, f in now.items() if listed.get(n) != f)
    gone = sorted(set(listed) - set(now))
    if action == "check":
        for n in changed:
            print("changed" if n in listed else "new", n)
        for n in gone:
            print("missing here", n)
        print(f"{len(now)} large files, {len(changed)} to push, {len(gone)} missing")
        return sys.exit(1 if changed or gone else 0)
    if action != "push":
        sys.exit(__doc__)

    have = {f["sha256"] for f in listed.values()}
    todo = {f["sha256"]: n for n, f in now.items() if f["sha256"] not in have}
    wrangler = shutil.which("wrangler") or sys.exit("wrangler is not installed: npm install -g wrangler")

    def push(item):
        digest, name = item
        done = subprocess.run([wrangler, "r2", "object", "put", f"{BUCKET}/{PREFIX}/{digest}", "--file", str(GAME / name),
                               "--content-type", "application/octet-stream", "--remote"], capture_output=True, text=True, encoding="utf-8", errors="replace")
        if done.returncode:
            raise RuntimeError(f"{name}: {(done.stderr or done.stdout)[-600:]}")
        print("uploaded", name, flush=True)
    with concurrent.futures.ThreadPoolExecutor(4) as pool:
        list(pool.map(push, todo.items()))
    FILES.write_text(json.dumps(now, indent=1, ensure_ascii=False) + "\n", "utf-8", newline="\n")
    print(f"{len(todo)} files uploaded; commit game-files.json")


# ---- a new IKEMEN release ---------------------------------------------------

def engine(path):
    """engine-files.json remembers every file as IKEMEN shipped it, so files we changed are told apart."""
    known = json.loads(ENGINE_FILES.read_text("utf-8")) if ENGINE_FILES.exists() else {}
    ours, new = [], {}
    with zipfile.ZipFile(path) as z:
        for i in z.infolist():
            name = i.filename
            if i.is_dir() or name.startswith(("save/", "chars/")) or name in ("README.md", "sound/.keep", "video/.keep"):
                continue
            data = z.read(i)
            new[name] = hashlib.sha256(data).hexdigest()
            p = GAME / name
            if p.exists() and sha(p) not in (known.get(name), new[name]):
                ours.append(name)
            elif not p.exists() and name in known:
                pass  # we removed it on purpose
            else:
                p.parent.mkdir(parents=True, exist_ok=True)
                p.write_bytes(data)
    ENGINE_FILES.write_text(json.dumps({"release": Path(path).name, **new}, indent=1, ensure_ascii=False) + "\n", "utf-8", newline="\n")
    print(f"{len(new)} files in the release")
    for n in ours:
        print("ours, not changed; compare by hand if IKEMEN changed it:", n)


def main():
    args = sys.argv[1:]
    match args:
        case ["update"]: update()
        case ["play"]:
            update()
            subprocess.Popen([GAME / "Ikemen_GO.exe"], cwd=GAME)
        case ["wasm"]: wasm()
        case ["web"]: web()
        case ["desktop", version]: desktop(version)
        case ["files", action]: files(action)
        case ["engine", path]: engine(path)
        case _: sys.exit(__doc__)


if __name__ == "__main__":
    main()
