if set -q HOMEBREW_PREFIX; and command -q brew
    return 0
end

for brew_path in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew
    if test -x "$brew_path"
        "$brew_path" shellenv fish | source
        break
    end
end
