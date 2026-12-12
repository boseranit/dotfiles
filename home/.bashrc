# Managed by the dotfiles repository.
# Machine environment is also needed by non-interactive login shells.
[[ -r "$HOME/.config/dotfiles/machine/shell.sh" ]] &&
  source "$HOME/.config/dotfiles/machine/shell.sh"

# SSH commands and non-interactive login shells need the same Pixi tools.
if [[ $- == *i* && -d "$HOME/.local/bin" && :$PATH: != *":$HOME/.local/bin:"* ]]; then
  PATH="$HOME/.local/bin:$PATH"
fi
if [[ -d "$HOME/.pixi/bin" && :$PATH: != *":$HOME/.pixi/bin:"* ]]; then
  PATH="$HOME/.pixi/bin:$PATH"
fi
export PATH

case $- in
  *i*) ;;
  *) return ;;
esac

HISTCONTROL=ignoreboth
HISTSIZE=5000
HISTFILESIZE=10000
shopt -s checkwinsize histappend

[[ -r "$HOME/.config/shell/aliases.sh" ]] &&
  source "$HOME/.config/shell/aliases.sh"
[[ -r "$HOME/.config/dotfiles/local/shell.sh" ]] &&
  source "$HOME/.config/dotfiles/local/shell.sh"

if [[ -x /usr/bin/dircolors ]]; then
  eval "$(dircolors -b)"
  alias ls='ls --color=auto'
fi

if ! shopt -oq posix; then
  [[ -r /usr/share/bash-completion/bash_completion ]] &&
    source /usr/share/bash-completion/bash_completion
fi
