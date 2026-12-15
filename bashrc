# .bashrc

[ -f /etc/bashrc ] && . /etc/bashrc

# PATH
function path_prepend {
    case ":$PATH:" in
        *":$1:"*) ;;
        *) PATH="$1${PATH:+:$PATH}" ;;
    esac
}

export PNPM_HOME="$HOME/.local/share/pnpm"
path_prepend "$HOME/.local/bin"
path_prepend "$HOME/bin"
path_prepend "$HOME/.local/share/pi-node/current/bin"
path_prepend "$PNPM_HOME/bin"
export PATH

# 以下仅对交互式 shell 生效
[[ $- != *i* ]] && return

# Prompt
PS1='\[\e[32m\]\W\[\e[0m\]\$ '

# Aliases & functions
alias la="ls -A"
alias ta="tmux a -t"
alias tnew="tmux new -s"
alias gs="git status"
alias open="xdg-open"
alias copy="wl-copy"
alias ca="conda activate"
alias gg="gcc -g"
alias val="valgrind"
alias agx="agy --dangerously-skip-permissions"

function today {
    local f="$HOME/notes/diary/$(date +%Y-%m-%d).md"
    mkdir -p "${f%/*}" && touch "$f" && code "$f"
}

# Extra configs
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do [ -f "$rc" ] && . "$rc"; done
    unset rc
fi

# Conda / Mamba
export MAMBA_EXE="$HOME/miniforge3/bin/mamba"
export MAMBA_ROOT_PREFIX="$HOME/miniforge3"
if [ -r "$MAMBA_ROOT_PREFIX/etc/profile.d/conda.sh" ]; then
    . "$MAMBA_ROOT_PREFIX/etc/profile.d/conda.sh"
    [ -r "$MAMBA_ROOT_PREFIX/etc/profile.d/mamba.sh" ] && . "$MAMBA_ROOT_PREFIX/etc/profile.d/mamba.sh"
else
    path_prepend "$MAMBA_ROOT_PREFIX/bin"
fi

# Tools
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init bash)"
[ -r /usr/share/fzf/shell/key-bindings.bash ] && . /usr/share/fzf/shell/key-bindings.bash
