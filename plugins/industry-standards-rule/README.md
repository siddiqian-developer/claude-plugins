# industry-standards-rule

A global switch that makes Claude answer every prompt with domain substance the way that
industry's practitioners would. It names the industry and the practitioner's perspective in an
opening line, uses the field's own vocabulary and established practice, tags each cited item
with its class in the field's own word, and flags any departure from established practice
unprompted. Works for any field: software, telecom, medicine, law, finance, fashion.

| You do | Effect |
|---|---|
| Type a prompt with domain substance | Domain line (first time and when the domain changes), field vocabulary, tagged items in every reply, deviations flagged |
| Ask a follow-up in the same domain | No domain line; tags and field vocabulary still apply |
| Type a chore ("commit this") | Nothing extra |
| `/industry-standards-rule:specialization <field>` | Saves your field as the default lens, e.g. `software and AI engineering` |
| `/industry-standards-rule:specialization none` | Generic: every prompt classified to its own industry |
| `/industry-standards-rule:off` / `on` / `status` | Switch, from the next prompt, no restart |

```
/plugin marketplace add siddiqian-developer/claude-plugins
/plugin install industry-standards-rule@siddiqian-plugins
```

Install at **user scope** so it works in every project.

## Example

> **Prompt:** What is the best way to stop my hair falling out?
>
> *Domain: medicine, dermatology (trichology). Answering from the perspective of a dermatologist
> specializing in hair.* First, separate shedding from loss. A sudden diffuse increase is usually
> telogen effluvium [clinical term] ... Topical minoxidil is the first-line option [first-line
> treatment] ... See a dermatologist if the loss is patchy, sudden or comes with scalp symptoms.

## Classes

Ten fixed classes, each rendered in the field's own word: standard, regulation, protocol,
framework, method, technique, best practice, tool, term, jargon. In medicine a *method* is shown
as *treatment*; in law, *remedy*; in finance, *rule*. The full table is in
[`scripts/rule.md`](scripts/rule.md).

## How it works

| Hook | Adds |
|---|---|
| `SessionStart` | The full rule, once per session and again after `/clear` or a compaction, plus your specialization and, for software or AI, a reference table of that field's standards |
| `UserPromptSubmit` | A short reminder on every prompt, so the rule survives a long session |

Claude decides per prompt whether it has domain substance; no classifier call is made, so the
plugin costs no API calls. The domain line and tags appear only in chat replies, never in files,
code or commits. A project's own vocabulary always wins: the rule maps to it, never replaces it.

On the first session with no saved specialization, Claude adds one line at the end of its first
reply offering to set one. It does not ask again.

| File | Meaning |
|---|---|
| `~/.claude/industry-standards-rule.off` | Present: off. Absent: on (the default) |
| `~/.claude/industry-standards-rule.json` | The saved specialization |

Turning it off stops new additions from the next prompt; text already added this session stays
until `/clear` or a new session.

Requires `python3` on `PATH`. If it is missing, the hook fails open and the plugin does nothing.
