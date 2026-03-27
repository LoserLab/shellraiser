# shellraiser

Terminal themes that actually go hard. Four handcrafted aesthetics for macOS Terminal.app. Each one comes with custom colors, a splash screen, themed command aliases, and built-in utilities.

Pick a theme. Open a new terminal. Feel something.

## The Themes

**1UP** // retro arcade
Phosphor green on CRT dark. Your prompt has three hearts (lives). Git commits show as HI-SCORE. Commands are game moves: `save`, `quickload`, `bossfight`, `rage`.

**MUJI** // minimalist
Warm cream on paper dark. A coffee cup splash screen. Cloud prompt. Everything is quiet and intentional: `gather`, `wellness`, `notice`, `countdown`.

**NEON** // cyberpunk
Neon cyan and hot pink on deep blue. Boot sequence splash. Lambda prompt. Hacker-flavored commands: `scan`, `probe`, `netscan`, `diagnostics`, `alert`.

**SHIBUYA** // vaporwave
Pink, cyan, lilac on deep purple. Japanese text splash. Sunset aesthetics: `drift`, `radio`, `vibes`, `palm`, `dream`.

## Install

```bash
git clone https://github.com/LoserLab/shellraiser.git
cd shellraiser
./install.sh
```

That's it. The installer shows you all four themes, you pick one, and it sets everything up. All themes get imported into Terminal.app so you can also switch via **Shell > New Window** in the menu bar.

Or skip the picker:

```bash
./install.sh neon
```

**Requirements:** macOS with Terminal.app and zsh (default since Catalina).

## Switch Themes

After installing, the `shellraiser` command is available from anywhere:

```bash
shellraiser shibuya
```

This swaps your shell theme, prompt, aliases, and Terminal.app default profile. Run `shellraiser` with no arguments to see your current theme and what's available.

You can also switch via Terminal.app's menu: **Shell > New Window** lists all four themes.

## Uninstall

```bash
./uninstall.sh
```

Restores your previous Terminal.app profile and removes shellraiser from `.zshrc`. Your original config is always backed up.

## Commands

Every theme has its own help command:

```
gamehelp      # 1UP
mujihelp      # MUJI
neonhelp      # NEON
shibuyahelp   # SHIBUYA
```

All themes cover the same functionality, just named to match the aesthetic:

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

Each theme is two files:

1. A **.terminal profile** that sets colors, font, cursor, and window size in Terminal.app
2. A **theme.zsh** that adds the prompt, splash screen, aliases, and utility functions

The installer backs up your existing config, imports all profiles into Terminal.app, sources your chosen theme in `.zshrc`, and adds a `shellraiser` command for switching later. Nothing is installed globally. Uninstall removes it cleanly.

## Previews

Open any file in `preview/` in a browser to see animated demos of each theme.

## Author

Built by [heathen](https://x.com/heathenft)

## License

MIT
