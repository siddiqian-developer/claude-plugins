---
name: claude-hub-uninstall
description: Remove claude-hub's command links and config blocks from this machine. Data is kept unless the user asks for it to be deleted.
argument-hint: "[delete data]"
disable-model-invocation: true
---

Argument: $ARGUMENTS

The script is `${CLAUDE_PLUGIN_ROOT}/scripts/hub-setup`. It does all the work: do not delete or edit any file yourself.

Add `--delete-data` only if the user asked, in the argument or in this conversation, to delete the data. That removes saved tasks, replies and the files setup created, and cannot be undone.

1. Run `"${CLAUDE_PLUGIN_ROOT}/scripts/hub-setup" uninstall --dry-run` (with `--delete-data` if asked for).
2. Show the user every line, including warnings, then ask for a yes with AskUserQuestion (header "Uninstall", options "Remove" and "Cancel"). Without a yes, stop.
3. Run the same command without `--dry-run` and report what it printed, including the last line about removing the plugin itself.
