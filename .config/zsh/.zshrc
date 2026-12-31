# in ~/.zshenv, executed `unsetopt GLOBAL_RCS` and ignored /etc/zshrc
test -r /etc/zshrc && source "$_"

umask 022

# History
HISTSIZE=10000
SAVEHIST=10000
HISTORY_IGNORE='(* --help|(bat|cat|cd|chmod|chown|cp|echo|ls|man|mv|rm|which)(| *)|git (add|blame|checkout|cherry-pick|commit|diff|log|rebase|reset|revert|show|status)(| *)|{*)'
test -d "$XDG_STATE_HOME/zsh" || mkdir -p "$_"
HISTFILE="$XDG_STATE_HOME/zsh/history"

# Use emacs key bindings
bindkey -e

# compinit
autoload -Uz compinit
test -d "$XDG_CACHE_HOME/zsh" || mkdir -p "$_"
compinit -C -d "$XDG_CACHE_HOME/zsh/zcompdump-$ZSH_VERSION"

# Cargo
export CARGO_HOME="$XDG_DATA_HOME/cargo"
export RUSTUP_HOME="$XDG_DATA_HOME/rustup"
test -f "$CARGO_HOME/env" && source "$_"

# Go
export GOBIN="$XDG_BIN_HOME"
export GOMODCACHE="$XDG_CACHE_HOME/go/mod"
export GOPATH="$XDG_DATA_HOME/go"

# Vite+ bin (https://viteplus.dev)
test -f "$XDG_CONFIG_HOME/vite-plus/env" && source "$_"

# mise
command -v mise >/dev/null && eval "$($_ activate zsh)"

# Starship
command -v starship >/dev/null && eval "$($_ init zsh)"

# Worktrunk
command -v wt >/dev/null && eval "$(wt config shell init zsh)"

# fzf
export FZF_DEFAULT_OPTS='--no-unicode --ansi'
export FZF_CTRL_T_OPTS='--cycle'
export FZF_CTRL_R_OPTS='--exact --cycle --reverse'
export FZF_ALT_C_OPTS='--cycle'
export FZF_COMPLETION_OPTS='--cycle'
if command -v fd >/dev/null; then
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude ".git" --color=always'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  _fzf_compgen_path() {
    fd --hidden --follow --exclude ".git" --color=always . "$1"
  }
  _fzf_compgen_dir() {
    fd --type d --hidden --follow --exclude ".git" --color=always . "$1"
  }
fi
if command -v fzf >/dev/null; then
  source <(fzf --zsh)
  bindkey "^S" fzf-history-widget
else
  bindkey "^R" history-incremental-pattern-search-backward
  bindkey "^S" history-incremental-pattern-search-forward
fi

# Sheldon
command -v sheldon >/dev/null && eval "$($_ source)"

# conf.d
for file in "$ZDOTDIR"/conf.d/*.zsh(N); do
  source "$file"
done
unset file

# local
test -f "$ZDOTDIR/.zshrc.local" && source "$_"

# zoxide
command -v zoxide >/dev/null && eval "$($_ init zsh)"
