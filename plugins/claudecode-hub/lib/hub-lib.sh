# Shared helpers for the hub-* scripts. Sourced, not executed.
# Data stays in ~/.claude-hub. Code is wherever this file is installed.
HUB="$HOME/.claude-hub"
HUB_CODE=$(dirname "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")")
# Prefer the links in ~/.local/bin: they survive a plugin update, the install
# directory does not.
if [ -x "$HOME/.local/bin/hub-state" ]; then HUB_BIN="$HOME/.local/bin"; else HUB_BIN="$HUB_CODE/bin"; fi
export HUB_BIN
SESSION=claude-hub
TARGET="=$SESSION:Monitor"
STATE="$HUB_BIN/hub-state"
case ":$PATH:" in *":$HUB_BIN:"*) ;; *) PATH="$HUB_BIN:$HOME/.local/bin:$PATH" ;; esac
export PATH

# The install directory in use now, which may be newer than HUB_CODE.
hub_code() { dirname "$(dirname "$(readlink -f "$STATE")")"; }

hub_session_up() { tmux has-session -t "=$SESSION" 2>/dev/null; }
hub_require_session() {
  hub_session_up || { echo "$(basename "$0"): tmux session '$SESSION' is not running. Run hub-start first." >&2; exit 1; }
}
hub_has_window() { tmux list-windows -t "=$SESSION" -F '#{window_name}' 2>/dev/null | grep -qx -- "$1"; }
# Print the pane id of a worker, or nothing.
hub_pane_of() {
  tmux list-panes -s -t "=$SESSION" -F '#{pane_id} #{@hub_worker}' 2>/dev/null |
    awk -v n="$1" '$2==n{print $1; exit}'
}
# The pane in Single focus (zoomed) in Monitor, or nothing. tmux drops the zoom
# whenever panes or the layout change, so read it first and restore it after.
hub_zoomed() {
  tmux list-panes -t "$TARGET" -f '#{&&:#{window_zoomed_flag},#{pane_active}}' -F '#{pane_id}' 2>/dev/null || true
}
# hub_rezoom <pane_id>: zoom that pane again if it is still in Monitor.
hub_rezoom() {
  [ -n "${1:-}" ] || return 0
  [ "$(tmux display-message -p -t "$1" '#{window_name} #{window_zoomed_flag}' 2>/dev/null)" = "Monitor 0" ] || return 0
  tmux resize-pane -Z -t "$1" >/dev/null 2>&1 || true
}
hub_retile() {
  local zoomed; zoomed=$(hub_zoomed)
  tmux select-layout -t "$TARGET" tiled >/dev/null 2>&1 || true
  hub_rezoom "$zoomed"
}
# Names become tmux targets, file names and wt.exe arguments.
hub_clean_name() {
  printf '%s' "$1" | tr -c 'A-Za-z0-9_-' '-' | sed 's/-\{2,\}/-/g; s/^-//; s/-$//'
}
# hub_spawn_pane <name> <dir> <command>: put a worker pane in Monitor, print its id.
hub_spawn_pane() {
  local name="$1" dir="$2" cmd="$3" pane count first cur tagged zoomed
  zoomed=$(hub_zoomed)
  if ! hub_has_window Monitor; then
    pane=$(tmux new-window -d -P -F '#{pane_id}' -t "=$SESSION:" -n Monitor -c "$dir" "$cmd")
  else
    count=$(tmux list-panes -t "$TARGET" | wc -l)
    first=$(tmux list-panes -t "$TARGET" -F '#{pane_id}' | head -n1)
    cur=$(tmux display-message -p -t "$first" '#{pane_current_command}')
    tagged=$(tmux display-message -p -t "$first" '#{@hub_worker}')
    if [ "$count" -eq 1 ] && [ -z "$tagged" ] && { [ "$cur" = bash ] || [ "$cur" = zsh ]; }; then
      pane="$first"
      tmux respawn-pane -k -t "$pane" -c "$dir" "$cmd"
    else
      hub_retile
      pane=$(tmux split-window -d -P -F '#{pane_id}' -t "$TARGET" -c "$dir" "$cmd")
    fi
  fi
  tmux set-option -p -t "$pane" @hub_worker "$name"
  tmux select-pane -t "$pane" -T "$name"
  # Keep the worker name: stop the program in the pane from overwriting the title.
  tmux set-option -p -t "$pane" allow-set-title off 2>/dev/null || true
  hub_retile
  hub_rezoom "$zoomed"
  printf '%s\n' "$pane"
}
# hub_release_last_pane <pane>: true when the pane is the only one in Monitor.
# It is then untagged so the caller can turn it back into an idle shell, which
# keeps the Monitor window (and the Control Room tab) alive.
hub_release_last_pane() {
  local pane="$1" info
  [ -n "$pane" ] || return 1
  info=$(tmux display-message -p -t "$pane" '#{window_name} #{window_panes}' 2>/dev/null) || return 1
  [ "$info" = "Monitor 1" ] || return 1
  tmux set-option -p -u -t "$pane" @hub_worker 2>/dev/null || true
  tmux set-option -p -u -t "$pane" allow-set-title 2>/dev/null || true
  tmux select-pane -t "$pane" -T "no workers"
  return 0
}
