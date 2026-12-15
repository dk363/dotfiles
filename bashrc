# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
# 幂等地把目录前置到 PATH, 已存在则不重复添加
# 用 function 关键字定义: bash 不对其后的函数名做 alias 展开, 避免与
# 会话里遗留的同名 alias 冲突 (例如 today)
function path_prepend {
    case ":$PATH:" in
        *":$1:"*) ;;
        *) PATH="$1${PATH:+:$PATH}" ;;
    esac
}

path_prepend "$HOME/.local/bin"
path_prepend "$HOME/bin"
path_prepend "$HOME/.local/share/pi-node/current/bin"
export PATH

# PATH 与 helper 对脚本同样有用, 以下内容只对交互式 shell 生效
case $- in
    *i*) ;;
    *) return ;;
esac

# Aliases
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

# the shortcut of writing diary
function today {
    local f="$HOME/notes/diary/$(date +%Y-%m-%d).md"
    mkdir -p "${f%/*}" && touch "$f" && code "$f"
}

# 只显示当前目录名
PS1='\[\e[32m\]\W\[\e[0m\]\$ '

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

# Conda / Mamba
# 静态 source profile.d 脚本, 替代 `conda shell.bash hook` 与 `mamba shell hook`,
# 每次启动 shell 省下约 0.17s 的 python 进程启动开销
export MAMBA_EXE="$HOME/miniforge3/bin/mamba"
export MAMBA_ROOT_PREFIX="$HOME/miniforge3"
_conda_sh="$HOME/miniforge3/etc/profile.d/conda.sh"
if [ -r "$_conda_sh" ]; then
    . "$_conda_sh"
    if [ -r "$HOME/miniforge3/etc/profile.d/mamba.sh" ]; then
        . "$HOME/miniforge3/etc/profile.d/mamba.sh"
    fi
else
    # 兜底: 静态脚本缺失时仍把 conda 放进 PATH, 保持幂等
    path_prepend "$HOME/miniforge3/bin"
fi
unset _conda_sh

if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init bash)"
fi

source /usr/share/fzf/shell/key-bindings.bash

# pnpm
export PNPM_HOME='/home/hsu/.local/share/pnpm'
case ":$PATH:" in
  ":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end
