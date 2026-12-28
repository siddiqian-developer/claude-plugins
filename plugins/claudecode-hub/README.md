# claudecode-hub

**Working with Claude Code, on one hand you want a holistic view of all sessions on one screen, but as nothing goes smoothly, you also want to dive deep into one session with "single" focus, and to shift between the two with one button.**

![Switching between Holistic view and Single focus with Alt+z](docs/views.gif)

| View | What you get | Switch |
|---|---|---|
| Holistic view | Every worker side by side on one screen | `Alt+z` |
| Single focus | A deep dive into the worker you are on, full screen | `Alt+z` |

To choose the worker, click its pane in Holistic view, then press `Alt+z`.

## How it works

An **Orchestrator** session sends tasks to **worker** sessions in tmux panes, and
their replies are pushed back into it. Workers survive a reboot.

## Requirements

| Need | Notes |
|---|---|
| Linux or WSL2 | macOS is not supported yet. Native Windows is not supported |
| `tmux`, `git` | |
| Python 3.11 or newer at `/usr/bin/python3` | |
| Claude Code | |
| Windows Terminal (`wt.exe`) | Optional, WSL only: opens the two tabs. Elsewhere use `hub-attach` |

## Install

```bash
claude plugin marketplace add siddiqian-developer/claude-plugins &&
claude plugin install claudecode-hub@siddiqian-plugins &&
claude "/claude-hub-setup"
```

Setup lists every change and waits for your yes. It never runs `sudo`.

| Setup changes | Detail |
|---|---|
| `~/.claude-hub/` | Creates the Orchestrator's `CLAUDE.md`, `rules.toml` and permissions. Existing files are left alone |
| `~/.local/bin/hub-*` | Links to the plugin's commands |
| `~/.tmux.conf` | A marked block with the key bindings below |
| `~/.bashrc`, `~/.zshrc` | A marked block that puts `~/.local/bin` on `PATH` |

Each edited file is backed up first. To see what is installed without changing
anything, run `/claude-hub-setup check`.

## Use

Open a new terminal, then:

```bash
hub-start                      # tmux session, Orchestrator, worker panes
hub-attach Orchestrator        # only if tabs did not open by themselves
```

Ask the Orchestrator in plain words, or run the commands yourself.

| Command | Use |
|---|---|
| `hub-add <name> <path> [claude args]` | Add a worker. `--shell` opens a plain shell instead |
| `hub-send <name> <message>` | Send a task or reply. Wakes a sleeping worker |
| `hub-list` | State of every worker: those waiting for you first, `ASLEEP` last |
| `hub-read <name> [lines]` | What is on a worker's screen |
| `hub-interrupt <name>` | Stop a worker's current turn |
| `hub-rm <name>` | Remove a worker |
| `hub-inbox [--all] [name]` | Worker replies in full |
| `hub-wait <name> [seconds]` | Block until a worker stops |
| `hub-rules check` / `test` / `log` | Auto reply rules in `~/.claude-hub/rules.toml` |

Two workers in one Git repository need separate worktrees:
`hub-add api ~/proj -w api`.

The key bindings apply to **every** tmux session on your account and replace
whatever those keys did before, including the standard `o` (next pane) and `x`
(kill pane). `Alt+z` switches views only in the hub; elsewhere it reaches the
program as usual. `z` after the prefix, tmux's own zoom, does the same.

| tmux key (no prefix) | Does |
|---|---|
| `Alt+z` | Holistic view and Single focus, back and forth |

| tmux key (after the prefix) | Does |
|---|---|
| `a` | Add a worker |
| `x` | Remove the worker in this pane |
| `o` | Open this worker in its own tab |
| `g` | Bring a worker window back into the grid |
| `r` | Break a pane out into its own window |

| State in `hub-list` | What to do |
|---|---|
| `NEEDS INPUT` | A permission prompt. Look with `hub-read` |
| `ASLEEP` | `hub-send` wakes it |
| `DOWN` | Run `hub-start` |
| `STARTING` for a long time | Answer the folder trust or login prompt in its pane |

In a Claude session, `/claude-hub-help` answers questions about all of this. If
you have your own command with that name, use `/claudecode-hub:claude-hub-help`.

Every worker reply starts a turn in the Orchestrator, which uses your plan. The
limits in `rules.toml` cap how many are pushed per hour.

## Update

```bash
claude plugin marketplace update siddiqian-plugins &&
claude plugin update claudecode-hub@siddiqian-plugins
```

The command links move to the new version when the next session starts. Running
`/claude-hub-setup` again applies any change to the config blocks. **Version 0.2.1 moves the
view switch to `Alt+z`:** run setup again, then `tmux source-file ~/.tmux.conf`.

## Uninstall

Remove the links and blocks **first**, then the plugin:

```bash
claude "/claude-hub-uninstall"
claude plugin uninstall claudecode-hub@siddiqian-plugins
```

`~/.claude-hub` is kept. Ask the skill to delete the data to remove saved tasks,
replies and the files setup created.

## Coming from a hand-installed `~/.claude-hub`

Setup keeps your data and `rules.toml`, replaces the old lines in your shell and
tmux files, and removes the old `claude-hub-help` command. Restart the hub
afterwards **from a new terminal** (`tmux kill-server` stops every tmux session,
so finish other tmux work first): an old terminal or a running tmux server still
has the old scripts on `PATH`. The old scripts stay in `~/.claude-hub` and are no longer used.

## Licence

MIT, see the repository's [LICENSE](../../LICENSE).
