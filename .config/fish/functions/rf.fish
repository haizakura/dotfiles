function rf --description "Find with ripgrep and fzf"
    _cmd_check fzf rg; or return 1
    if _cmd_check -q bat
        set bat bat
    else if _cmd_check -q batcat
        set bat batcat
    else
        echo -e "$(set_color red)Error$(set_color normal): 'bat' command not found" >&2
        return 1
    end

    argparse H -- $argv; or return 1
    set -q _flag_H; and set _flag_H --hidden
    test (uname) = Darwin; and set exclude "-g !Applications -g !Library"
    set rg "rg -L --line-number --no-heading --color always --smart-case $_flag_H $exclude --"

    # Keep each search's two queries private, including across concurrent panes.
    set -lx rf_dir (mktemp -d); or return 1
    set toggle '
        if string match -q "*ripgrep*" "$FZF_PROMPT"
            printf "%s" "$FZF_QUERY" > "$rf_dir/rg"
            echo \'unbind(change)+change-prompt(fzf> )+enable-search+transform-query:cat "$rf_dir/fzf" 2>/dev/null\'
        else
            printf "%s" "$FZF_QUERY" > "$rf_dir/fzf"
            echo \'rebind(change)+change-prompt(ripgrep> )+disable-search+transform-query:cat "$rf_dir/rg"\'
        end'

    test "$EDITOR" = code; and set edit "$EDITOR -g {1}:{2}"; or set edit "$EDITOR {1} +{2}"

    fzf -d: \
        --height 100% --disabled \
        --header "Alt-0: Switch between ripgrep/fzf" \
        --prompt "ripgrep> " \
        --color "hl:-1:underline,hl+:-1:underline:reverse" \
        --preview "$bat --color always {1} --highlight-line {2}" \
        --preview-window "up,border-bottom,+{2}+3/3,~3" \
        --bind "start:toggle-preview+reload:$rg {q} || true" \
        --bind "change:reload:sleep 0.1; $rg {q} || true" \
        --bind "alt-0:transform:$toggle" \
        --bind "enter:become($edit)"
    set -l result $status
    rm -f "$rf_dir/rg" "$rf_dir/fzf"
    rmdir "$rf_dir"
    return $result
end
