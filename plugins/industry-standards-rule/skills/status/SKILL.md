---
name: status
description: Report whether the industry standards rule is on or off. Use when the user says /industry-standards-rule:status.
disable-model-invocation: true
---

Run `test -f ~/.claude/industry-standards-rule.off && echo off || echo on` and reply with one line: "Industry standards rule is <on|off>."
