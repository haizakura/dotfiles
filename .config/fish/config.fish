set fish_greeting

# Fish already searches functions/ itself. Add nested directories once.
for dir in $__fish_config_dir/functions/*/**/
    set dir (path normalize "$dir")
    contains -- "$dir" $fish_function_path; or set -gp fish_function_path "$dir"
end

if test -r ~/.orbstack/shell/init2.fish
    source ~/.orbstack/shell/init2.fish
end

# uv
fish_add_path --path "$HOME/.local/bin"
