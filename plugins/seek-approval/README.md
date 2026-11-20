# seek-approval

Get an instruction understood and every consequential decision approved **before**
anything is built. For people who want Claude to ask instead of guess.

## Why: instructions have gaps, and Claude fills them silently

### Summary

An instruction is rarely a complete specification. It can be ambiguous, contradict
itself, leave decisions out, take things for granted, or bundle several actions
into one sentence. Claude usually fills each gap **silently** with a plausible
default, an unstated assumption, and you find out which way it went only after the
work is done. This plugin turns every gap into an explicit question with four ready
answers, the recommended one first, so every reading and every consequential
decision is one you approved before anything is built.

### Detail

An instruction for a task is almost never a complete specification. Requirements
engineering has names for what goes wrong with natural-language requirements, and
ISO/IEC/IEEE 29148 lists their opposites as qualities every requirement should have
(unambiguous, consistent, complete, singular, verifiable):

| Defect (standard term) | What it looks like in an instruction | Example |
|---|---|---|
| **Ambiguity** | One sentence, several reasonable readings | "Clean up the logging": delete noisy lines, change levels, or switch libraries? |
| **Inconsistency** (conflicting requirements) | Two parts of the instruction, or this instruction and an earlier one, cannot both be true | "Keep it minimal" plus "handle every edge case" |
| **Incompleteness** | A decision the work needs that the instruction never mentions | Where the result goes, what happens on failure, what to name it |
| **Implicit (tacit) requirements** | Something the person takes for granted and never says | "Of course it must not touch the production database" |
| **Compound requirements** (not singular) | Several actions in one sentence, each needing its own reading | "Merge the branch, then tidy the docs" |

A human contractor would ask. A coding assistant usually does not: it resolves each
of these **silently**, with a plausible default, and keeps going. Each silent default
is an **unstated assumption**, and they compound. The defaults are reasonable in
general, but they come from the assistant's idea of a typical project, not from what
is in your head. You find out which way each gap was filled only when you read the
result, after the work and the cost are spent, and some of them you never find out.

This plugin stops the silent filling. It makes requirements elicitation and
requirements validation, which a human analyst does before building, a step Claude
must complete before acting:

- **Every gap is surfaced, not filled.** Each ambiguity, conflict, missing decision
  and implied point becomes an explicit question.
- **Every question has four real answers**, each describing different work. You pick
  rather than write the answer from scratch, and the recommended one comes first
  with its reason, so a quick pass takes seconds.
- **Your own contradictions come back to you.** When two of your instructions clash,
  or one answer clashes with another, the grill step puts the conflict in front of
  you as a question instead of quietly choosing a winner.
- **You know the whole build before it starts.** By the time anything is written,
  every reading and every consequential decision is one you approved. Nothing that
  depends on an unasked decision is executed.

The cost is a few question sheets at the start of a task. The return is no rework
from a misread instruction, and a record of decisions you can point to later.

## What is in the plugin

| Skill | Invoke | Does |
|---|---|---|
| `seek-approval` | `/seek-approval:seek-approval <instruction>` | Classifies the input, then runs understanding, decisions, or both |
| `seek-approval-understanding` | loaded by the entry skill | Splits the instruction into atomic points; one question per point with four readings that differ in what would be done |
| `seek-approval-build-decisions` | loaded by the entry skill | Splits the build into decisions; asks the consequential ones in batches of four |
| `grill-me` | `/seek-approval:grill-me <idea>` | Adversarial review: steelman, hidden assumptions, counter-arguments, failure modes, the cheaper alternative |

Every question has exactly four genuine options, the recommended one first with
its reason. Both flows grill their own options before asking and the approved set
after, and put each finding to you as another four-option question.

## Install

```
/plugin marketplace add siddiqian-developer/claude-plugins
/plugin install seek-approval@siddiqian-plugins
```

## Tutorial

### 1. Pick the entry point

| You have… | Type |
|---|---|
| A task to do or build | `/seek-approval:seek-approval <the task>` |
| A design, plan or proposal whose decisions you want settled | `/seek-approval:seek-approval <the proposal>` |
| A question you want answered correctly, not quickly | `/seek-approval:seek-approval <the question>` (understanding only, nothing is built) |
| An idea you want attacked, not executed | `/seek-approval:grill-me <the idea>` |

The entry skill decides which flow applies. If it cannot tell, its first question
asks you which.

### 2. Walk-through: one instruction, end to end

Say you type:

```
/seek-approval:seek-approval Add a dark mode to the settings page and remember the user's choice, keep it simple
```

**Step A: understanding.** Claude splits the instruction into atomic points,
including the ones you implied but did not say, and asks one question per point.
You do not see the split as a list; you see it as the questions:

| Point | Comes from | What is unclear |
|---|---|---|
| Point 1 | "Add a dark mode" | A full dark theme, a toggle for an existing one, or follow the operating system? |
| Point 2 | "to the settings page" | The control lives on settings, but does the theme apply to settings only or the whole app? |
| Point 3 | "remember the user's choice" | Remember per browser, per account on the server, or both? |
| Point 4 | "keep it simple" (*implied constraint*) | Simple for the user (one switch) or simple to build (no server change)? |

Each point arrives as a question with four readings, for example:

```
Point 3: "remember the user's choice". Where should the choice be stored?

  ● Browser storage (Recommended)
    No server change and works offline. Costs: the choice does not follow
    the user to another device.
  ○ The user's account on the server
  ○ Both: browser first, synced to the account when signed in
  ○ Do not store it; follow the operating system setting instead
```

Pick one, or type your own answer. Up to four questions arrive per sheet.

**Step B: the grill on your answers.** Once every point has an approved reading,
Claude checks the set as a whole. Suppose you chose "the user's account on the
server" for Point 3 and "simple to build, no server change" for Point 4. Those
contradict each other, and instead of picking one silently, Claude asks:

```
Grill P4: Point 3 (store on the server) needs an API change, which Point 4
(no server change) rules out. Which wins?

  ● Do the browser version now, the server sync as a later task (Recommended)
  ○ Point 3 wins: accept the server change
  ○ Point 4 wins: switch Point 3 to browser storage only
  ○ Drop "remember the choice" from this task
```

**Step C: build decisions.** With the meaning settled, Claude lists the decisions
the build needs. Those your codebase or your answers already force are named in
one line so you can override them, for example "Forced: the existing theme tokens.
Defaulted: the switch component already used on the settings page." The
consequential ones are asked as `Decision 1`, `Decision 2`, … in dependency order,
four options each. A decision whose options depend on an earlier answer waits for
the next sheet.

**Step D: the build.** Only now is anything written. If a new consequential
decision appears halfway through, Claude stops and asks it the same way, rather
than deciding it and telling you afterwards.

### 3. Answering well

| Do | Why |
|---|---|
| Read the description under the recommended option, not just the label | The reason and the cost are there; the label is only the choice |
| Type your own answer when none of the four fits | Every sheet accepts free text; the four are a head start, not a limit |
| Change an earlier answer if a later question shows it was wrong | Interacting points are re-asked, so correcting one is cheap |
| Use it for instructions you would be annoyed to see misread | For a one-line obvious fix, the questions cost more than a misreading would |

### 4. Using grill-me on its own

`grill-me` has two modes:

- **Your idea:** `/seek-approval:grill-me We should cache every API response for a day`.
  You get the strongest version of the idea, its hidden assumptions (checked where
  they can be), the best case against it, concrete failure modes, a cheaper
  alternative, and the version that survives.
- **Your critique of something:** hand it a numbered list of objections to a
  document or plan. Every point gets a verdict, Held (with evidence), Changed or
  Partial, and none is skipped.

## Related

`quick-hotfix` in this marketplace has seek-approval variants that settle the
instruction first, then apply a small fix under a test budget.
