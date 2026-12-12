# ls
if command -v lsd >/dev/null; then
  alias ls='lsd --icon=never --date="+%Y-%m-%dT%H:%M:%S%z"'
elif command -v eza >/dev/null; then
  alias ls='eza --time-style="long-iso"'
fi

# diff
alias diff='diff --color=auto'

# Neovim
alias vi='nvim'
alias vim='nvim'
