# in ~/.zshenv, executed `unsetopt GLOBAL_RCS` and ignored /etc/zshrc
test -r /etc/zshrc && source "$_"

umask 022

if [[ "$TERM" != 'dumb' ]]; then
  stty -ixon -ixoff
fi

# History
HISTSIZE=10000
SAVEHIST=10000
HISTORY_IGNORE='(* --help|(bat|cat|cd|chmod|chown|cp|echo|ls|man|mv|rm|which)(| *)|git (add|blame|checkout|cherry-pick|commit|diff|log|rebase|reset|revert|show|status)(| *)|{*)'
mkdir -p "$XDG_STATE_HOME/zsh"
HISTFILE="$XDG_STATE_HOME/zsh/history"

# Use emacs key bindings
bindkey -e

command -v sheldon >/dev/null && eval "$($_ source)"
