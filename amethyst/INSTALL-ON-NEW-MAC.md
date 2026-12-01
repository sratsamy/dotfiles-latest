# Install this Amethyst setup on a new Mac

Instructions for an agent (or a person) on a Mac that already has this dotfiles
repo pulled. Run the steps in order. Check each result before you go to the
next step. Background on why each step is needed is in `README.md`.

## 1. Check the dotfiles link

`~/.dotfiles` must point at this repo.

```sh
ls -la ~/.dotfiles
ls ~/.dotfiles/amethyst/amethyst.yml ~/.dotfiles/amethyst/layouts/accordion.js
```

If `~/.dotfiles` does not exist, link it to the repo folder:

```sh
ln -s ~/code/dotfiles-latest ~/.dotfiles
```

## 2. Stop AeroSpace

AeroSpace and Amethyst must not run at the same time.

```sh
pgrep -lf -i aerospace && osascript -e 'quit app "AeroSpace"'
```

Tell the user to remove AeroSpace from System Settings > General > Login Items.

## 3. Install Amethyst

```sh
brew install --cask amethyst
```

If Homebrew is not installed or is blocked, tell the user to download
Amethyst from https://github.com/ianyh/Amethyst/releases and drag it to
`/Applications`.

## 4. Link the config and the accordion layout

Before you link, look at the targets. If `~/.config/amethyst` or the layout
link already exists, show it to the user and ask before you replace it.

```sh
ls -la ~/.config/amethyst ~/Library/Application\ Support/Amethyst/Layouts 2>&1

ln -s ~/.dotfiles/amethyst ~/.config/amethyst
mkdir -p ~/Library/Application\ Support/Amethyst/Layouts
ln -s ~/.dotfiles/amethyst/layouts/accordion.js ~/Library/Application\ Support/Amethyst/Layouts/accordion.js
defaults write com.amethyst.Amethyst disable-dotfile-conflict-warning -bool true
```

`Layouts` must be a real folder with `accordion.js` linked into it. Do not
link the `Layouts` folder itself: Amethyst then ignores the layout without an
error.

## 5. Start Amethyst and give it Accessibility permission

An agent cannot grant this permission. The user must do it.

```sh
open -a Amethyst
open "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"
```

Tell the user:

1. Find Amethyst in the list and turn it on.
2. If Amethyst is not in the list, click `+`, select `/Applications/Amethyst.app`, and click Open.
3. Confirm with the password or Touch ID.
4. Press `alt+shift+z` to relaunch Amethyst.

If the switch is greyed out, an MDM profile blocks it. The user must ask IT
to allow Amethyst.

## 6. Verify

```sh
pgrep -lf Amethyst
defaults read com.amethyst.Amethyst | grep select-accordion-layout
```

Both commands must print a line. Then ask the user to press `alt+space`. A
popup with the layout name must appear in the middle of the screen.

If `alt+space` does nothing, another app (Raycast, Alfred, an input-source
switcher) uses that shortcut. Change `cycle-layout` in `amethyst.yml`.

## 7. Optional

Tell the user they can turn on "Start at login" in Amethyst Preferences >
General. `amethyst.yml` cannot set it.

## Keys to tell the user about

| Keys | Action |
| --- | --- |
| `alt+space` / `alt+shift+space` | next / previous layout (popup shows the name) |
| `alt+d` / `alt+,` | fullscreen / accordion |
| `alt+h` / `alt+l` | previous / next window |
| `alt+shift+n` / `alt+shift+p` | move window to next / previous monitor |
| `alt+i` | show the current layout name |
| `alt+shift+z` | relaunch Amethyst after a config change |

Full key list: `README.md`.
