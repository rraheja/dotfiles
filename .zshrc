
# Created by `pipx` on 2023-07-16 08:19:02
export PATH="$PATH:$HOME/.local/bin"
export PATH="/usr/local/sbin:$PATH"

# Source zsh-autocomplete if available
if [ -f /usr/local/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh ]; then
  source /usr/local/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh
fi

# Source git-prompt if available
if [ -f /usr/local/etc/bash_completion.d/git-prompt.sh ]; then
  source /usr/local/etc/bash_completion.d/git-prompt.sh
fi

  if type brew &>/dev/null; then
    FPATH=$(brew --prefix)/share/zsh-completions:$FPATH

    autoload -Uz compinit
    compinit
  fi

GIT_PS1_SHOWDIRTYSTATE=TRUE
GIT_PS1_SHOWSTASHSTATE=TRUE
GIT_PS1_SHOWUNTRACKEDFILES=TRUE
GIT_PS1_SHOWUPSTREAM=TRUE

# Color prompt for git
reset=$(tput sgr0)
boldgreen=$(tput setaf 2)$(tput bold)
green=$(tput setaf 2)
purple=$(tput setaf 5)
cyan=$(tput sgr0)$(tput setaf 6)
boldred=$(tput setaf 1)$(tput bold)
boldwhite=$(tput setaf 7)$(tput bold)
boldyellow=$(tput setaf 3)$(tput bold)

PROMPT='%B%m%~%b %# '
# setopt PROMPT_SUBST ; PS1='[$purple%n@%m $boldgreen%~ $boldwhite$(__git_ps1 "$cyan($boldyellow%s$cyan)")$reset] $PROMPT_CHAR '
setopt PROMPT_SUBST ; PS1='[%B%F{magenta}%n@%m%f %F{green}%~%f%b (%B%F{yellow}$(__git_ps1 "%s")%f%b)] $PROMPT_CHAR '
