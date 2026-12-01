# Amethyst

Replacement for `../aerospace`. Amethyst is an automatic tiling WM (xmonad-style)
rather than a tree WM, so the config shape is different but the two features you
wanted from AeroSpace are both here.

## Files

| File | Linked to | Notes |
| --- | --- | --- |
| `amethyst.yml` | `~/.config/amethyst/` (whole dir symlinked) | Overrides the in-app Preferences UI |
| `layouts/accordion.js` | symlinked *into* `~/Library/Application Support/Amethyst/Layouts/` | Only this path is scanned — no XDG support for layouts as of 0.25.1 |

Install (also in `../bootstrap.2026.sh`):

```sh
brew install --cask amethyst
ln -s ~/.dotfiles/amethyst ~/.config/amethyst
mkdir -p ~/Library/Application\ Support/Amethyst/Layouts
ln -s ~/.dotfiles/amethyst/layouts/accordion.js ~/Library/Application\ Support/Amethyst/Layouts/accordion.js
defaults write com.amethyst.Amethyst disable-dotfile-conflict-warning -bool true
```

`Layouts` must be a real directory with the `.js` files symlinked into it.
Symlinking `Layouts` itself does not work: `LayoutType.availableLayoutStrings()`
fails to enumerate it and swallows the error (`log.error("failed to parse custom
layouts")`), so the layout just never shows up and its hotkey is never bound.
Verify a layout loaded with:

```sh
defaults read com.amethyst.Amethyst | grep select-accordion-layout
```

Then grant Accessibility permission in System Settings → Privacy & Security, and
enable "Start at login" in Amethyst's General preferences if wanted (that one is
app-pref only, not settable from this file).

## The two features

**Auto fullscreen** — built in: the `fullscreen` layout (`alt+d`) gives every
window the whole screen and `alt+h` / `alt+l` cycles which one is on top. No
peeking neighbours.

**Accordion** — not built in; `layouts/accordion.js` implements it against
Amethyst's custom-layout JS API. It is the equivalent of AeroSpace's
`default-root-container-layout = 'accordion'` with `accordion-padding = 30`:
every window is full screen, the focused one is inset by 30px on whichever
side has a neighbour, so you see a sliver of the window before/after it in the
stack. It is first in `layouts:`, so it is the default layout. `alt+,` selects
it, matching the old `alt-comma = 'layout accordion ...'` binding.

Padding is adjustable live: `alt+-` / `alt+=` shrink/grow it, `alt+0` resets to
30. Set `AXIS = "vertical"` at the top of `accordion.js` to make neighbours peek
top/bottom instead of left/right.

## Keybindings

`mod1` = `alt`, `mod2` = `alt+shift`, matching the AeroSpace bindings.

| Keys | Action |
| --- | --- |
| `alt+h` / `alt+l` | focus prev / next window in the stack |
| `alt+shift+h` / `alt+shift+l` | swap focused window prev / next |
| `alt+m` / `alt+shift+enter` | focus main / promote to main |
| `alt+space` / `alt+shift+space` | cycle layout forward / backward |
| `alt+,` `alt+/` `alt+d` `alt+s` `alt+b` `alt+f` | accordion / tall / fullscreen / wide / bsp / floating |
| `alt+-` `alt+=` `alt+0` | accordion padding down / up / reset (main pane ratio in tall & wide) |
| `alt+p` / `alt+n` | focus prev / next screen |
| `alt+w` `alt+e` `alt+r` | focus screen 1 / 2 / 3 |
| `alt+shift+w/e/r` | throw window to screen 1 / 2 / 3 |
| `alt+shift+n` / `alt+shift+p` | move window to next / previous screen (wraps) |
| `alt+shift+1..9` | throw window to macOS Space 1..9 |
| `alt+shift+←/→` | throw window to Space left / right |
| `alt+t` / `alt+shift+t` | float this window / disable tiling |
| `alt+i` `alt+z` `alt+shift+z` | show layout / re-scan windows / relaunch |

## Differences from AeroSpace worth knowing

- **No workspaces.** Amethyst uses macOS Spaces. It can throw a window to Space
  N but cannot focus Space N (macOS owns that — `ctrl+N`). The 30+ lettered
  AeroSpace workspaces, `workspace-to-monitor-force-assignment`,
  `on-window-detected` auto-assignment, `move-all-to-workspace.sh` and
  `move-app-to-workspace.sh` have no equivalent. If that turns out to matter,
  AeroSpace's config is still in `../aerospace`.
- **No binding modes**, so the `service` / `moveapp` modes are gone.
- **No directional focus.** Focus is index-based cycling (ccw/cw), hence h/l
  only; `alt+j` / `alt+k` are unbound because a command can take just one
  binding.
- `alt+enter` is deliberately unbound here so Hammerspoon keeps the WezTerm
  dropdown (`../hammerspoon/wezterm_dropdown.lua`).

## Editing

This file overrides the Preferences UI, so change YAML, not the GUI, then
`alt+shift+z` to relaunch. Full default key list with every available option:
`/Applications/Amethyst.app/Contents/Resources/default.amethyst`.
Custom layout API: https://github.com/ianyh/Amethyst/blob/development/docs/custom-layouts.md
