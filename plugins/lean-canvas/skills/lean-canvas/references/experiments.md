# Experiments: from riskiest assumption to validated learning

## Ranking the assumptions

Score each assumption in the register on two axes, 1 to 5:

| Axis | 1 | 5 |
|---|---|---|
| Uncertainty | Evidence already in hand | Pure guess |
| Impact if wrong | A box changes | The canvas is void |

Rank by the product. Name the top one for value (does the segment want this?) and the top
one for growth (can we reach and keep them?). Those are Ries's **value hypothesis** and
**growth hypothesis**, the leap-of-faith assumptions. Test value before growth; there is no
point growing something nobody wants.

## Experiment types, in the Running Lean order

| Stage | Experiment | Tests | Ends when |
|---|---|---|---|
| Problem/solution fit | **Problem interview** | Customer Segments, Problem, Existing Alternatives | The top problem is confirmed as a must-have by most interviewees and the early adopter trait is clear |
| Problem/solution fit | **Solution interview** | UVP, Solution, Revenue (price) | Interviewees say they would pay the stated price for the demo; some commit (letter of intent, pre-order, pilot) |
| Product/market fit | **MVP** | Key Metrics, Channels | Activation and retention hold at the thresholds set in advance |
| Scale | Growth experiments | Channels, Unfair Advantage | Out of this skill's scope |

Interviews are run by the user, not by Claude. The skill writes the script and the scoring
sheet; it never invents interview results.

## Problem interview script (adapted from Maurya, *Running Lean*)

Twenty to thirty minutes, in person or on a call, with early adopters only. Target ten to
twenty interviews before deciding anything.

| Section | Minutes | What to do |
|---|---|---|
| Welcome | 2 | Set the frame: learning, not selling. Nothing to demo |
| Collect demographics | 2 | Confirm the early adopter traits. Note any that disqualify |
| Tell a story | 2 | Describe the problem context in the customer's words, without the solution |
| Problem ranking | 4 | Read the three problems. Ask them to rank. Ask which they would add |
| Explore the customer's worldview | 15 | For each problem: how do you deal with it today (Existing Alternative)? What does it cost you? When did it last happen? Must-have, nice-to-have, or not needed? |
| Wrap up | 2 | Ask for referrals to others like them. Ask permission to follow up with a solution |
| Document | 5 | Score the sheet immediately after |

### Scoring sheet, per interview

| Field | Value |
|---|---|
| Early adopter traits present | yes / partly / no |
| Problem rank given | 1-2-3 order |
| Top problem rated | must-have / nice-to-have / not needed |
| Existing alternative | free text |
| Cost of the alternative | money, time or risk, in their words |
| Referrals | count |
| Quote worth keeping | verbatim |

Save each sheet under `{doc_workspace}/interviews/` as `pi-NN-YYYY-MM-DD.md`.

### Deciding

Set the threshold before the first interview and write it in the register. A typical one:
"at least 6 of 10 early adopters rate the top problem must-have and name a costly existing
alternative". Meeting it validates the problem; missing it triggers a pivot-or-persevere
decision, named by type (customer segment pivot, customer need pivot, zoom-in, etc.). An
inconclusive result means more interviews or a sharper segment, not a build.

## Solution interview script, in brief

Run only after the problem is validated. Same frame; add a demo (mock-ups suffice), walk the
solution against each confirmed problem, then **state the price** and watch the reaction.
Record: would use, would pay, price reaction (too high, fair, suspiciously low), commitment
obtained. Threshold example: "at least 5 of 10 say they would pay the stated price; at
least 2 commit to a pilot".

## Metric thresholds for the MVP

Write them before the build, per AARRR stage that is live. A threshold is a number and a
window: "40% of activated users return in week 2". Thresholds set after the data is in are
not experiments.
