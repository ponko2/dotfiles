# Language
export LANG=ja_JP.UTF-8

# XDG Base Directory
export XDG_BIN_HOME="${XDG_BIN_HOME:-$HOME/.local/bin}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export ZDOTDIR=$XDG_CONFIG_HOME/zsh

export PATH
export MANPATH
export FPATH

# -U: keep only the first occurrence of each duplicated value
# ref. https://zsh.sourceforge.io/Doc/Release/Shell-Builtin-Commands.html#index-typeset
typeset -U PATH path MANPATH manpath FPATH fpath

# ignore /etc/zprofile, /etc/zshrc, /etc/zlogin, and /etc/zlogout
# ref. https://zsh.sourceforge.io/Doc/Release/Files.html
# ref. https://zsh.sourceforge.io/Doc/Release/Options.html#index-GLOBALRCS
setopt no_global_rcs

# per-user site-functions, which zsh does not search by default.
# ref. https://github.com/zsh-users/zsh/blob/master/INSTALL
fpath+=("$XDG_DATA_HOME/zsh/site-functions"(N-/))

# path_helper reorders PATH each time it runs, so child shells skip the rest of this block.
if [ -n "${__HOME_ZSHENV_SOURCED-}" ]; then return; fi
export __HOME_ZSHENV_SOURCED=1

# copied from /etc/zprofile
# system-wide environment settings for zsh(1)
test -x /usr/libexec/path_helper && eval "$($_ -s)"

# mise
# ref. https://mise.jdx.dev/bootstrap/packages/brew.html#the-prefix
# ref. https://docs.brew.sh/Tips-and-Tricks#load-homebrew-from-the-same-dotfiles-on-different-operating-systems
path=(/opt/homebrew/bin(N-/) /home/linuxbrew/.linuxbrew/bin(N-/) $path)

# Homebrew
command -v brew >/dev/null && eval "$($_ shellenv zsh)"

# Prefer user-local binaries over other globally installed tools.
path=("$XDG_BIN_HOME"(N-/) $path)
