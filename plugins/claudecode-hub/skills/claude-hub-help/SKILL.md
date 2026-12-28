---
name: claude-hub-help
description: Help for claude-hub, the multi-session hub with an Orchestrator and worker panes. Use for questions about hub-* commands, workers that are stuck, asleep or crashed, getting the hub back after a reboot, or checking the install.
argument-hint: "[what you want to do]"
allowed-tools: Read, Bash(hub-list), AskUserQuestion
---

Question: $ARGUMENTS

Answer about claude-hub only. This is a help request: **change nothing**. The only command you may run is `hub-list`.

Sources, in this order. Never invent a command or flag.

1. The Commands table and working rules in `~/.claude-hub/CLAUDE.md`. If that file does not exist, setup has not run: use `${CLAUDE_PLUGIN_ROOT}/defaults/CLAUDE.md`.
2. The usage comment at the top of each script in `${CLAUDE_PLUGIN_ROOT}/bin/`. Read a script before quoting a flag you are not sure of.

When you list workers, keep the order `hub-list` prints: those waiting for the user first (`NEEDS INPUT`, then a worker whose last message asks a question), then `IDLE`, `WORKING`, and `ASLEEP` last.

Holistic view (every worker on one screen) and Single focus (one worker full screen) switch with `Alt+z`, no prefix. If `Alt+z` does nothing, setup has not run since version 0.2.1, or the running tmux server has not read `~/.tmux.conf` again.

## With a question

Reply with the exact command in a code block, with real names and paths where known and `<placeholders>` where not, then one sentence on what it does. If no hub command does it, say so and give the closest one.

## With no question

If this conversation shows what the user is doing (a worker waiting on a permission prompt, asleep, down or crashed, a task just sent, an install error), give the one to three commands that fit, with real worker names. Run `hub-list` if you need the current state.

If the conversation shows nothing about that, ask with AskUserQuestion, header "Help with", question "What do you need help with in claude-hub?", these four options:

| Option | Then answer with |
|---|---|
| Set up or check | Whether `~/.claude-hub` exists, what setup does, and the offer below |
| Start workers and send tasks | `hub-start`, `hub-add`, `hub-send`, `hub-list`, `hub-read` |
| A worker is stuck, asleep or crashed | Run `hub-list`, then the step for each state: NEEDS INPUT, ASLEEP, DOWN, STARTING |
| Get back after a reboot | `hub-start`; workers come back ASLEEP and `hub-send` wakes one |

If the question tool is not available, show the four options as a numbered list and wait.

## Offering setup

When `~/.claude-hub` does not exist, a `hub-*` command is not found, or the user picked "Set up or check", offer setup: they run `/claudecode-hub:claude-hub-setup`, or `/claudecode-hub:claude-hub-setup check` to report without changing anything. Do not run setup yourself.
