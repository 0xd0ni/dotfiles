# hakutaku

macOS setup: [AeroSpace](https://github.com/nikitabobko/AeroSpace) (tiling window manager), [SketchyBar](https://github.com/FelixKratz/SketchyBar) (status bar), [JankyBorders](https://github.com/FelixKratz/JankyBorders) (focused window border) and [Ghostty](https://ghostty.org) (terminal).

## Setup

```sh
brew install --cask nikitabobko/tap/aerospace ghostty
brew install FelixKratz/formulae/sketchybar FelixKratz/formulae/borders
brew install --cask font-iosevka-curly font-symbols-only-nerd-font

ln -s "$PWD/aerospace/config.toml" ~/.config/aerospace/aerospace.toml
ln -s "$PWD/aerospace/arrange"     ~/.config/aerospace/arrange
ln -s "$PWD/aerospace/arrange"     ~/.local/bin/aerospace-arrange
ln -s "$PWD/sketchybar"            ~/.config/sketchybar
mkdir -p ~/.config/borders ~/.config/ghostty
ln -s "$PWD/borders/bordersrc"     ~/.config/borders/bordersrc
ln -s "$PWD/ghostty/config"        ~/.config/ghostty/config
```

Set the macOS menu bar to hide automatically so SketchyBar can replace it: System Settings → Menu Bar → "Automatically hide and show the menu bar" → Always.

AeroSpace starts SketchyBar and borders on launch.

## AeroSpace

### Workspaces

| Keys | Workspace | Apps sent there | Monitor |
|---|---|---|---|
| `alt-1` | `term` | Ghostty, Terminal | external |
| `alt-2` | `slack` | Slack | built-in |
| `alt-3` | `code` | Code, Kiro, Kiro Crew, Herdr | external |
| `alt-4` | `notes` | Obsidian | built-in, movable |
| `alt-5` | `web` | Brave, Chrome, Safari | external |
| `alt-6` | `firefox` | Firefox | built-in |
| `alt-9` | `misc` | Every other app | current |
| `alt-0` | `spotify` | Spotify | built-in |

The layout is for the laptop plus one external monitor (the HP at home); it doesn't matter which side the external is on. With two identical externals (the Dells at work, named `… (1)` and `… (2)` by macOS), `code` and `term` go on the middle one and `web` on the right one (counted by position, since macOS names them `(1)` and `(2)` inconsistently). If the laptop is used alone, everything is on the built-in display.

The mouse pointer follows focus: it jumps to the focused window or monitor when you switch with the keyboard, unless it's already there.

`slack`, `spotify` and `firefox` are pinned to the built-in display. The others can be moved with `alt-shift-tab` or `ctrl-alt-1`/`2`/`3` (`notes` defaults to the built-in display); their default screen is set in `DEFAULT_MONITORS` in `aerospace/arrange`, which runs when AeroSpace starts and whenever you press `alt-shift-a`.

Finder, Preview, QuickTime and a few other utilities float in whichever workspace they open in. Apps are sent to their workspace when a window opens. To tidy windows that are already open, press `alt-shift-a` or run `aerospace-arrange`. It reads the rules from the config, so new rules apply to it automatically.

### Moving Obsidian to another monitor

Obsidian lives on `notes`, which starts on the built-in display but isn't pinned, so it can be taken to an external monitor for a while:

1. Press `alt-4` to switch to `notes`.
2. Press `ctrl-alt-2` (middle Dell, or the only external) or `ctrl-alt-3` (right Dell). `alt-shift-tab` also works, stepping through the monitors one at a time.

To get it back on the built-in display, press `alt-4` then `ctrl-alt-1`, or press `alt-shift-a` to send every workspace back to its default monitor. AeroSpace also puts it back when it starts.

### Keys

| Keys | Action |
|---|---|
| `alt-h` / `alt-l` | Focus left / right, crossing onto other monitors |
| `alt-j` / `alt-k` | Focus down / up, wrapping within the workspace |
| `alt-tab` / `` alt-` `` | Cycle to the next / previous window in the workspace, showing it fullscreen |
| `alt-f` | Toggle fullscreen for the focused window |
| `alt-1` … `alt-6`, `alt-9`, `alt-0` | Switch to a workspace |
| `alt-shift-` + the same number | Move the focused window to a workspace and follow it |
| `alt-shift-a` | Send every open window back to its workspace, and every workspace back to its monitor |
| `alt-shift-tab` | Move the current workspace to the next monitor (not `slack`, `spotify`, `firefox`, which are pinned) |
| `ctrl-alt-1` / `2` / `3` | Move the current workspace to monitor 1 / 2 / 3, counted left to right (1 = built-in) |
| `shift-alt-h` / `shift-alt-l` | Previous / next workspace |
| `alt-r` | Enter resize mode |
| `alt-p` | Passthrough mode: disable all AeroSpace keys until `alt-p` again |

Resize mode (shown in SketchyBar while active):

| Keys | Action |
|---|---|
| `-` / `shift-=` | Shrink / grow by 50px |
| `=` | Make all windows equal size |
| `esc` / `enter` / `ctrl-c` | Back to normal mode |

### CLI

Useful for actions without a key, or for testing a command before binding it in `[mode.main.binding]`.

| Command | Action |
|---|---|
| `aerospace move left\|down\|up\|right` | Move the focused window within the layout |
| `aerospace join-with left\|down\|up\|right` | Group the focused window with its neighbour in a new container |
| `aerospace layout tiles horizontal vertical` | Toggle tiles between horizontal and vertical |
| `aerospace layout accordion horizontal vertical` | Toggle accordion between horizontal and vertical |
| `aerospace layout floating tiling` | Toggle the focused window between floating and tiled |
| `aerospace fullscreen` | Toggle fullscreen for the focused window |
| `aerospace flatten-workspace-tree` | Reset the workspace layout |
| `aerospace move-workspace-to-monitor --wrap-around next` | Send the current workspace to the next monitor |
| `aerospace workspace-back-and-forth` | Jump to the previous workspace |
| `aerospace reload-config` | Reload the config |
| `aerospace list-workspaces --all` | List workspaces |
| `aerospace list-windows --workspace focused` | List windows in the current workspace |
| `aerospace list-monitors` | List monitor names, for `workspace-to-monitor-force-assignment` |
| `aerospace list-apps` | List running apps with bundle IDs, for `on-window-detected` rules |

To send a new app to a workspace, add a rule above the catch-all at the end of the `on-window-detected` list. Only the first matching rule runs.

## SketchyBar

Shows the workspaces (focused one in orange), the AeroSpace mode outside normal mode, the focused app, battery and clock. Colours live in `sketchybar/colors.sh`.

```sh
sketchybar --reload
```

## Borders

`borders/bordersrc` draws a 7px rounded orange border around the focused window only. Restart it after changes:

```sh
pkill borders; borders &
```

## Ghostty

### CLI

If `ghostty` isn't on your `PATH`, use `/Applications/Ghostty.app/Contents/MacOS/ghostty`.

| Command | Purpose |
|---|---|
| `ghostty +validate-config` | Check the config for errors |
| `ghostty +show-config` | Print the effective config |
| `ghostty +show-config --default --docs` | Print every option with docs |
| `ghostty +list-fonts` | List available fonts (`\| grep -i curly` to check one) |
| `ghostty +list-themes` | Browse themes interactively, with preview |
| `ghostty +list-keybinds` | Show active keybinds (`--default` for built-ins) |
| `ghostty +list-actions` | List actions usable in `keybind =` |
| `ghostty +version` | Version and build info |

### Built-in shortcuts

| Keys | Action |
|---|---|
| `cmd+shift+,` | Reload config (opacity changes need a full restart) |
| `cmd+,` | Open config file |
| `cmd+alt+i` | Toggle terminal inspector |
| `cmd+t` / `cmd+n` | New tab / window |
| `cmd+d` / `cmd+shift+d` | Split right / down |
| `cmd+[` / `cmd+]` | Previous / next split |
| `cmd+shift+enter` | Zoom current split |
| `cmd+enter` | Toggle fullscreen |
| `cmd+k` | Clear screen |
| `cmd+=` / `cmd+-` / `cmd+0` | Font size up / down / reset |

### Custom keybinds

| Keys | Sends | Effect |
|---|---|---|
| `opt+←` / `opt+→` | `esc b` / `esc f` | Word back / forward |
| `opt+backspace` | `ctrl+w` | Delete word |
| `cmd+←` / `cmd+→` | Home / End | Line start / end |
| `cmd+shift+[` / `cmd+shift+]` | `ctrl+b` + `p` / `n` | tmux previous / next window (overrides Ghostty's tab shortcuts) |
| `shift+enter` | `esc enter` | Newline without submitting (e.g. Claude Code) |

`theme` is TokyoNight Night in both light and dark mode.

## TODO

- [ ] Launcher: [Leader Key](https://github.com/mikker/LeaderKey)
