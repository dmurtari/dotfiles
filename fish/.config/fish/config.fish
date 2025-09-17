if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :

# pnpm
set -gx PNPM_HOME "/Users/domenic.sumiya/Library/pnpm"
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
set fish_cursor_default     block      blink
set fish_cursor_insert      line       blink
set fish_cursor_replace_one underscore blink
set fish_cursor_visual      block

fnm env --use-on-cd | source

source "$HOME/.cargo/env.fish" 

pyenv init - fish | source
