---
name: claude-hub-setup
description: Set up claude-hub on this machine, or report on the install with the argument check.
argument-hint: "[check]"
disable-model-invocation: true
---

Argument: $ARGUMENTS

The script is `${CLAUDE_PLUGIN_ROOT}/scripts/hub-setup`. It does all the work: do not edit any file yourself, and never run `sudo`.

**If the argument is `check`:** run `"${CLAUDE_PLUGIN_ROOT}/scripts/hub-setup" check`, report the result, and stop. Change nothing.

**Otherwise:**

1. Run `"${CLAUDE_PLUGIN_ROOT}/scripts/hub-setup" check`.
2. If a required item is MISSING or a PROBLEM is listed, show the command or action that fixes it, and stop. The user runs it.
3. If there is nothing to change, say so and stop.
4. Show the user every change listed, then ask for a yes with AskUserQuestion (header "Setup", options "Apply these changes" and "Cancel"). Without a yes, stop.
5. Run `"${CLAUDE_PLUGIN_ROOT}/scripts/hub-setup" apply`. Report what it printed, including backup paths and any restart it asks for.
6. End with the next step: run `hub-start` in a terminal, and `/claude-hub-help` for the commands.
