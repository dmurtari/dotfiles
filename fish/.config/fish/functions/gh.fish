# gh-stack can't query the background through tmux and falls back to its dark palette.
function gh --wraps gh
    if not set -q GH_STACK_THEME
        if defaults read -g AppleInterfaceStyle &>/dev/null
            set -fx GH_STACK_THEME dark
        else
            set -fx GH_STACK_THEME light
        end
    end
    command gh $argv
end
