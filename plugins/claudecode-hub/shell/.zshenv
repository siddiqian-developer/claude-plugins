# zsh start-up for hub shell workers: load the user's own files, then the wrapper.
[ -f "${HUB_ZDOTDIR:-$HOME}/.zshenv" ] && . "${HUB_ZDOTDIR:-$HOME}/.zshenv"
