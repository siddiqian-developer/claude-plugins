# Point zsh back at the user's directory, so history and .zlogin behave normally.
_hub_shell="$ZDOTDIR"
ZDOTDIR="${HUB_ZDOTDIR:-$HOME}"
case "${HISTFILE:-}" in "$_hub_shell/"*) HISTFILE="$ZDOTDIR/.zsh_history" ;; esac
[ -f "$ZDOTDIR/.zshrc" ] && . "$ZDOTDIR/.zshrc"
. "$_hub_shell/claude-fn.sh"
unset _hub_shell
