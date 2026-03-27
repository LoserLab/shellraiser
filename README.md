# shellraiser

Your terminal is boring. Fix that.

Four themed shells for macOS Terminal.app. Each one rewires your prompt, colors, splash screen, and commands into something that actually looks like you give a damn.

No electron apps. No config files to babysit. Just run the installer and pick your poison.

## The Themes

**1UP** // retro arcade
Phosphor green on pitch black. Three hearts for a prompt. Your git commits are a HI-SCORE. Commands named like a game because your terminal should feel like one: `save`, `quickload`, `bossfight`, `rage`.

**MUJI** // minimalist
Warm cream on dark paper. Coffee cup splash. Cloud prompt. For the person who wants their terminal to feel like a quiet morning with a pour-over. `gather`, `wellness`, `notice`, `countdown`.

**NEON** // cyberpunk
Cyan and hot pink on void blue. Boot sequence. Lambda prompt. Your terminal pretends it's jacked into a mainframe. `scan`, `probe`, `netscan`, `diagnostics`, `alert`.

**SHIBUYA** // vaporwave
Pink, lilac, cyan on deep purple. Japanese text splash. Palm trees. Sunset gradient ASCII. Pure aesthetic overload. `drift`, `radio`, `vibes`, `palm`, `dream`.

## Install

```bash
git clone https://github.com/LoserLab/shellraiser.git
cd shellraiser
./install.sh
```

Picker shows all four. Choose one. Done.

Skip the menu if you already know what you want:

```bash
./install.sh neon
```

All four profiles get loaded into Terminal.app. Switch anytime from **Shell > New Window** in the menu bar.

**Requires:** macOS, Terminal.app, zsh.

## Switch Themes

`shellraiser` command works from anywhere after install:

```bash
shellraiser shibuya
```

No args shows your current theme and what's available.

## Uninstall

```bash
./uninstall.sh
```

Puts everything back exactly how it was. Your old config is backed up.

## Commands

Each theme has its own help:

```
gamehelp      # 1UP
mujihelp      # MUJI
neonhelp      # NEON
shibuyahelp   # SHIBUYA
```

Same functionality, different names. Because a cyberpunk terminal shouldn't call things the same as a minimalist one.

| | 1UP | MUJI | NEON | SHIBUYA |
|---|---|---|---|---|
| List files | `look` | `look` | `scan` | `look` |
| Open Finder | `loot` | `gather` | `extract` | `open_here` |
| Change dir | `warp` | `go` | `jack` | `drift` |
| Git commit | `save` | `save` | `commit` | `save` |
| Git status | `score` | `status` | `gitstat` | `gitstatus` |
| System info | `hp` | `sip` | `sysinfo` | `specs` |
| Health bars | `stats` | `wellness` | `diagnostics` | `vibes` |
| Timer | `countdown` | `countdown` | `countdown` | `countdown` |

## How It Works

Two files per theme:

1. **.terminal profile** handles colors, font, cursor, window size
2. **theme.zsh** handles prompt, splash screen, aliases, utilities

Installer backs up your config, imports all profiles into Terminal.app, sources your theme in `.zshrc`, adds the `shellraiser` command. Nothing installed globally. Uninstall nukes it clean.

## Previews

Open any file in `preview/` in a browser to see the themes animate.

## Author

Built by [heathen](https://x.com/heathenft)

## License

MIT
