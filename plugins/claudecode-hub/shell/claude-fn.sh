# Sourced by the shell of a `hub-add --shell` worker (zsh or bash).
# Wraps `claude` so a session typed by hand reports to the hub.
unalias claude 2>/dev/null
claude() {
  local bin="${CLAUDE_HUB_CMD:-claude}" a name_it=1 rc
  case "${1:-}" in
    agents|auth|auto-mode|daemon|doctor|gateway|install|logs|mcp|plugin|plugins|project|setup-token|stop|ultrareview|update|upgrade)
      command "$bin" "$@"; return ;;
  esac
  for a in "$@"; do
    case "$a" in
      -p|--print|-v|--version|-h|--help) command "$bin" "$@"; return ;;
      # Resuming keeps the conversation's own name.
      -r|--resume|--resume=*|-c|--continue|-n|--name|--name=*|--from-pr|--from-pr=*) name_it=0 ;;
    esac
  done
  [ "$name_it" = 1 ] && set -- -n "$HUB_WORKER" "$@"
  command "$bin" --settings "$(dirname "$(dirname "$(readlink -f "$HUB_BIN/hub-state")")")/hooks/settings.json" "$@"
  rc=$?
  # Back at the prompt: hub-send must not type here.
  "$HUB_BIN/hub-state" set "$HUB_WORKER" status=shell 2>/dev/null
  return "$rc"
}
