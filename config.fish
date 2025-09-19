# Homebrew path (Intel Mac)
#/usr/local/bin/brew shellenv | source

# OR Homebrew path (Apple Silicon)
#/opt/homebrew/bin/brew shellenv | source

# Pyenv init
set -x PYENV_ROOT $HOME/.pyenv
set -x PATH $PYENV_ROOT/bin $PATH
status --is-interactive; and pyenv init - | source

if status is-interactive
    if not set -q TMUX
        tmux attach -t main || tmux new -s main
    end
end

# --- Prompt ---
function fish_prompt
    set_color green
    echo -n (pwd) "> "
    set_color normal
end

# Created by `pipx` on 2025-08-31 08:37:21
set PATH $PATH /Users/mervin/.local/bin

thefuck --alias f | source
