#!/bin/bash
set -euo pipefail

if [[ $(uname -s) != Darwin ]]; then
    echo "This setup supports macOS only." >&2
    exit 1
fi

repo=$(cd "$(dirname "$0")" && pwd -P)
config_dir=${XDG_CONFIG_HOME:-"$HOME/.config"}

# Homebrew may already be installed but missing from a new login shell's PATH.
if ! command -v brew >/dev/null; then
    export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
fi
if ! command -v brew >/dev/null; then
    installer=$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)
    /bin/bash -c "$installer"
fi
brew bundle install --file="$repo/Brewfile" --no-upgrade

# Link files individually so an existing config directory can be reused.
git -C "$repo" ls-files -z --cached --others --exclude-standard -- .config/ |
while IFS= read -r -d '' file; do
    src="$repo/$file"
    dst="$config_dir/${file#.config/}"
    if [[ ! -f "$src" || "$src" -ef "$dst" ]]; then
        continue
    fi
    if [[ -e "$dst" || -L "$dst" ]]; then
        echo "Keeping existing $dst" >&2
        continue
    fi
    mkdir -p "${dst%/*}"
    ln -s "$src" "$dst"
done

# Docker is optional. Leave existing completions alone.
completion="$config_dir/fish/completions/docker.fish"
if command -v docker >/dev/null && [[ ! -e "$completion" && ! -L "$completion" ]]; then
    mkdir -p "${completion%/*}"
    docker_fish=$(docker completion fish)
    printf '%s\n' "$docker_fish" > "$completion"
fi

fish_path="$(brew --prefix)/bin/fish"
if [[ ! -x "$fish_path" ]]; then
    echo "Cannot find fish at $fish_path" >&2
    exit 1
fi
if ! grep -Fxq "$fish_path" /etc/shells; then
    printf '%s\n' "$fish_path" | sudo tee -a /etc/shells >/dev/null
fi

login_shell=$(dscl . -read "/Users/$(id -un)" UserShell)
if [[ "${login_shell#UserShell: }" != "$fish_path" ]]; then
    chsh -s "$fish_path"
fi

echo "Dotfiles setup complete."
