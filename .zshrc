# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/paultichonczuk/.docker/completions $fpath)
autoload -Uz compinit
(( ${+_comps[docker]} )) || compinit
# End of Docker CLI completions
export PATH="$HOME/.local/bin:$PATH"

# ---- Settings ported from .bashrc (zsh / macOS) ----

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS SHARE_HISTORY

# Prompt: starship if available (same as bash)
if command -v starship &>/dev/null; then
  eval "$(starship init zsh)"
fi

# Aliases (macOS ls uses -G instead of --color)
alias ls='ls -G'
alias l='ls -al'

# Node Version Manager
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# secrets
[ -f ~/.secrets ] && . ~/.secrets
