### Personal dotfiles repository

- System: macOS
- Package Manager: Homebrew
- Terminal emulators: Rex and kitty
- Shell: fish
- Dependencies: [Brewfile](Brewfile)
- Required Fonts: [Maple Mono NF CN](https://github.com/subframe7536/maple-font)

### Setup

Run `./setup.sh` from a macOS checkout. It installs Homebrew if needed, runs
`brew bundle install --no-upgrade`, and sets Fish as your login shell.
Registering Fish in `/etc/shells` may require your password.

The script links individual files under `$XDG_CONFIG_HOME` (default
`~/.config`) and leaves existing files and symlinks alone. Rerun it after
pulling new config files or installing Docker to generate missing completions.
Keep the checkout in place so the links continue to work.

Edit [theme.fish](.config/fish/conf.d/theme.fish) to change Fish colors.
Universal variables and generated completions stay local.

### Rex shortcuts

[Rex](.config/rex/init.lua) mirrors the [kitty shortcuts](.config/kitty/keybinds.conf).
On macOS, use Option for Alt and release it before the second key in a sequence.

| Shortcut | Action |
| --- | --- |
| `Cmd+F` | Browse scrollback in copy mode. Search with `/` or `?` and exit with `Esc` or `q`. |
| `Alt+N` | Split right in the current directory |
| `Alt+P` then `X` | Close the focused pane |
| `Alt+J` / `Alt+K` | Focus the next / previous pane |
| `Alt+T` then `N` / `X` / `R` | Create / close / rename a tab |
| `Alt+L` / `Alt+H` | Switch to the next / previous tab |
| `Alt+O` / `Alt+I` | Move the tab forward / backward |

After editing `~/.config/rex/init.lua`, run `rex config check && rex config reload`.
