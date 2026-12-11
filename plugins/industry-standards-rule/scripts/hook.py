#!/usr/bin/env python3
"""industry-standards-rule: SessionStart and UserPromptSubmit hook.

SessionStart adds the full rule (rule.md) once per session, and again after a
clear or a compaction, plus the saved specialization and, for software or AI,
references/software-and-ai.md. UserPromptSubmit adds a short reminder on every
prompt. Claude decides per prompt whether it has domain substance.

Files, all under ~/.claude:
    industry-standards-rule.off    present -> off, absent -> on (the default)
    industry-standards-rule.json   {"specialization": "<field>" | null, "asked": true}

When the JSON file is missing, this hook writes it with "asked": true and asks
Claude to offer the setting once, in one line at the end of its first reply,
so the question never blocks a task and never repeats.

stdout must be one JSON object or nothing: a stray print disables the hook.
Everything fails open: any error prints nothing and exits 0.
"""

from __future__ import annotations

import json
import os
import re
import sys

HOME = os.path.expanduser("~/.claude")
OFF_FLAG = os.path.join(HOME, "industry-standards-rule.off")
CONFIG = os.path.join(HOME, "industry-standards-rule.json")
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RULE = os.path.join(ROOT, "scripts", "rule.md")
SOFTWARE_AI = os.path.join(ROOT, "references", "software-and-ai.md")
SOFTWARE_AI_MATCH = re.compile(
    r"\b(software|ai|ml|llm|machine learning|artificial intelligence|"
    r"devops|sre|mlops|llmops|data (science|engineering))\b",
    re.IGNORECASE,
)

REMINDER = (
    "Industry standards rule applies to this turn if the prompt has domain "
    "substance, asked or not; stay silent on chores. Build and implement "
    "requests count, however short. Domain line: one line naming the industry, "
    "sub-discipline and practitioner perspective, written only on the first "
    "reply with domain substance in the session and when the domain or "
    "sub-discipline changes; a same-domain follow-up has no domain line. When "
    "due, it opens the turn's first text even when the turn starts with tool "
    "calls or ends in a clarifying question or question dialog; name the "
    "governing standards before any design, and word questions and options in "
    "the field's terms. Answer in the field's own vocabulary and established "
    "practice. Tags are required in every such reply, brief or not: each named "
    "standard, method, technique, best practice, tool or term gets its class in "
    "the field's own word on first mention, e.g. 'grounding [technique]', "
    "'CBC [diagnostic test]'. Flag any deviation from established practice "
    "(name it, the risk, the fix; the user decides), and in regulated fields "
    "include the field's referral threshold. Domain line and tags in chat "
    "replies only, never in files or commits. Never replace a term the "
    "project's own files already use; give the mapping instead."
)

ASK = (
    "No specialization is saved for the industry standards rule. At the end of "
    "your first reply in this session, after doing what was asked, add one line: "
    "\"Industry standards: set your specialization with "
    "/industry-standards-rule:specialization <field>, or leave it generic.\" "
    "Do not ask again."
)


def reminder() -> str:
    config = load_config() or {}
    spec = (config.get("specialization") or "").strip()
    if spec:
        return REMINDER + f" The user's specialization is {spec} (plus the project's domain)."
    return REMINDER


def load_config() -> dict | None:
    try:
        with open(CONFIG, encoding="utf-8") as f:
            return json.load(f)
    except FileNotFoundError:
        return None
    except Exception:
        return {}


def session_start() -> str:
    with open(RULE, encoding="utf-8") as f:
        parts = [f.read()]
    config = load_config()
    if config is None:
        try:
            os.makedirs(HOME, exist_ok=True)
            with open(CONFIG, "w", encoding="utf-8") as f:
                json.dump({"specialization": None, "asked": True}, f)
        except Exception:
            pass
        parts.append(ASK)
        return "\n\n".join(parts)
    spec = (config.get("specialization") or "").strip()
    if spec:
        parts.append(
            f"## The user's specialization\n\n{spec}. Use it as the default lens "
            "for prompts in or near this field; classify every other prompt to "
            "its own industry."
        )
        if SOFTWARE_AI_MATCH.search(spec):
            with open(SOFTWARE_AI, encoding="utf-8") as f:
                parts.append(f.read())
    return "\n\n".join(parts)


def main() -> None:
    if os.path.exists(OFF_FLAG):
        return
    event = sys.argv[1] if len(sys.argv) > 1 else "UserPromptSubmit"
    try:
        sys.stdin.read()
        text = session_start() if event == "SessionStart" else reminder()
    except Exception:
        return
    print(json.dumps({"hookSpecificOutput": {
        "hookEventName": event,
        "additionalContext": text,
    }}))


if __name__ == "__main__":
    main()
