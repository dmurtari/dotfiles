if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :

# pnpm
set -gx PNPM_HOME "$HOME/Library/pnpm"
if not string match -q -- $PNPM_HOME $PATH
    set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end

# fzf intergation with fish shell
fzf --fish | source

# append empty line after commands
function postexec_test --on-event fish_postexec
    echo
end

# my settings
set fish_cursor_default block blink
set fish_cursor_insert line blink
set fish_cursor_replace_one underscore blink
set fish_cursor_visual block

# Set Z variables using HOME variable
set -gx Z_DATA "$HOME/.local/share/z/data"
set -gx Z_DATA_DIR "$HOME/.local/share/z"
set -gx Z_EXCLUDE "^$HOME\$"

fnm env --use-on-cd | source

pyenv init - --no-rehash fish | source

set -gx EDITOR emacsclient
set -gx ALTERNATE_EDITOR nvim

set -gx GPG_TTY (tty)
set -gx SSH_AUTH_SOCK "$HOME/.ssh/proton-pass-agent.sock"

function fish_user_key_bindings
    for mode in insert default visual
        bind -M $mode \cf forward-char
    end
end

# bun
set -gx BUN_INSTALL "$HOME/.bun"
set -gx PATH $BUN_INSTALL/bin $PATH
set -gx PATH "$HOME/.emacs.d/bin" $PATH
set -gx PATH "$HOME/.config/emacs/bin" $PATH
set -gx PATH "$HOME/.local/bin" $PATH
set -gx PATH "$HOME/.npm-global/bin" $PATH

# go
set -x -U GOPATH $HOME/go
