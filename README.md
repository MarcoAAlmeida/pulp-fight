# Pulp Fight

A fighting game inspired by pulp noir magazines, free and non-commercial.

- **Play in the browser:** [games.jaime.stream/pulp-fight](https://games.jaime.stream/pulp-fight/)
- **Download for Windows:** [Releases](https://github.com/MarcoAAlmeida/pulp-fight/releases)

## What it is

A night cab driver who used to be a reporter. Forty people in a ship's hold,
and a newspaper that says there was nobody. Pulp Fight tells its story in
magazine issues, and for now you play them as fights.

The fighting is where it starts. We want a game that mixes genres, the way a pulp
magazine did: mini-games, platformer levels, text adventures, and whatever else
the next issue asks for.

Three fighters are ours, drawn with AI in our studio,
[boterie](https://github.com/MarcoAAlmeida/boterie): **Dalva**, **Bootleg
Dalva** and **Estela Vidal**. The browser version has those three. The download
adds thirteen fighters made by the M.U.G.E.N community.

## Built on IKEMEN GO

Pulp Fight is built on [IKEMEN GO](https://github.com/ikemen-engine/Ikemen-GO),
an open-source fighting game engine. It is excellent, it is free, and this game
would not exist without it. **Thank you to everyone who works on it.** If you
want to make a fighting game, start there, not here.

This repository starts from IKEMEN GO 1.0.0 and keeps its full history, so every
author's name stays on their work. It is a separate project because we want to
add things a fighting game engine was never meant to have, and that the IKEMEN
community may have no use for. We still follow their releases and bring in what
helps us. If we fix something that is useful to them, we offer it back.

The browser version is possible thanks to
[fiiight](https://github.com/mathmati/fiiight), by mathmati, who connected the
engine to a web page's graphics, sound and files.

## The world this comes from

**M.U.G.E.N** is a fighting game engine released by Elecbyte in 1999. It came
almost empty, and anyone could add a character, a stage or a song. People did,
for more than twenty-five years: they drew, coded, balanced and shared thousands
of fighters. IKEMEN GO is a modern, open-source engine that plays the same
content.

Much of that content is fan work. A fan takes a character from Street Fighter or
The King of Fighters, rebuilds how they move, often mixes ideas from several
games, and gives the result away. What you see on screen may be the work of five
people: one ripped the sprites, another edited them, others wrote the code, the
effects and the sounds. The readme in each character's folder is where they
thank each other.

Players then collect their favourites into big packs, passed around in forums,
videos and shared folders. That is how most people meet M.U.G.E.N, and it has a
cost: names get lost on the way.

### What is allowed, as we understand it

This is our understanding, not legal advice.

- **The engine is free software.** IKEMEN GO is under the MIT licence. Anyone may
  use, change and share it, keeping the licence and the names.
- **The characters are in a grey area.** Ryu belongs to Capcom and King to SNK. The
  fan's code and drawings are the fan's own work, on top of someone else's
  character. Companies often tolerate this when nobody makes money from it, but
  tolerance is not permission, and it can end.
- **The authors set conditions.** Nearly every readme here says the same thing: a
  non-profit fan work, not to be used commercially.
- **Soundtrack recordings are different.** Naming the composer doesn't give anyone
  the right to share the recording.

### What we do about it

- **Pulp Fight is free and stays free.** Don't sell it or put it behind a payment.
- **Everyone is credited.** The list of contents, [roster.toml](roster.toml), needs
  an author for every character, stage and song; the build stops without one.
  Both versions of the game include the credits.
- **We leave out what we can't credit.** Several stages stayed out because we
  couldn't confirm who made them.
- **The music may be shared.** The menus and stages play songs whose licence allows it,
  with credit. No soundtrack recordings from other games were added to them.
- **Original readmes stay** in each character's folder, unchanged.

Is something here yours, and the credit is wrong, or you would rather it wasn't
here? [Open an issue](https://github.com/MarcoAAlmeida/pulp-fight/issues) and we
will correct it or take it out.

## Credits

| Fighter | Made by |
| --- | --- |
| Dalva, Bootleg Dalva | Marco Almeida, based on King by Jmorphman |
| Estela Vidal | Marco Almeida, based on CVS Mature by tJ, on a base by Warusaki3 |
| King, Chun-Li, Ken | Jmorphman |
| Mature | tJ, on a base by Warusaki3 |
| Cammy, Sakura, Yuri, Ryu, Akuma | Phantom.of.the.Server |
| Mai, Poison | DivineWolf |
| Eliza | SilentRipper and DivineWolf |
| Blair | Dampir and DivineWolf |

| Song | By |
| --- | --- |
| [Jazz Drums](https://pixabay.com/music/modern-jazz-jazz-drums-151324/) | aktasok |
| [The Best Jazz Club In New Orleans](https://pixabay.com/music/traditional-jazz-the-best-jazz-club-in-new-orleans-164472/) | Paolo Argento |
| [Suspenseful Jazz - Film Noir Music](https://pixabay.com/music/suspense-suspenseful-jazz-film-noir-music-579923/) | Sonican |

The songs are used under the Pixabay Content License. Stages and the rest are in
[game/CREDITS.txt](game/CREDITS.txt).

Street Fighter, Capcom vs. SNK and their characters belong to Capcom; The King of
Fighters, Fatal Fury, Art of Fighting and theirs to SNK; Blair Dame to Arika. None
of them made or approved this game.

## Licence

The engine's code, and our changes to it, are under the MIT licence:
[LICENCE.txt](LICENCE.txt). The licences of the menus, fonts and libraries are in
[game/LICENSES.txt](game/LICENSES.txt). **The MIT licence does not cover the
characters, stages, music and art in `game/`:** those belong to their authors and
are here for non-commercial use only.

## Working on it

[AGENTS.md](AGENTS.md) explains how to run the game from a clone, add content,
take IKEMEN updates and publish both versions.
