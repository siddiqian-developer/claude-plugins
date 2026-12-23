# Lean Canvas box guide

Coaching questions, acceptance tests and failure modes for each box, in the Running Lean
order. The acceptance test is what `validate` checks against. The failure modes are the
things to push back on in `create`.

## 1 · Customer Segments and Early Adopters

| | |
|---|---|
| Ask | Who has this problem? Who has it worst, today, and is already paying something (money, time, workaround) to deal with it? Can you name ten of them? |
| Accept | A segment narrow enough to list ten reachable people or firms. An early adopter sub-segment defined by a trait, not a demographic ("CTOs who failed an audit last year", not "mid-size companies") |
| Refuse | "Everyone", "enterprises", "SMEs", a segment the user cannot reach, two segments on one canvas (use two canvases) |
| Why first | Every other box is written from this segment's point of view. A canvas with a vague segment has nine vague boxes |

## 2 · Problem and Existing Alternatives

| | |
|---|---|
| Ask | What are the top three problems this segment has? How do they solve each one today? What does that cost them? When did they last hit it? |
| Accept | At most three problems, ranked. Each phrased as the customer would, with no product noun in it. Each has an existing alternative, including "nothing" or "a spreadsheet" |
| Refuse | A solution dressed as a problem ("they lack a gateway"). A problem with no existing alternative (if nobody works around it, it may not hurt). More than three |
| Test | Could an early adopter read the problem line and say "yes, that is my Tuesday"? |

## 3 · Unique Value Proposition and High-Level Concept

| | |
|---|---|
| Ask | Finish: "[segment] get [outcome] without [the pain of the existing alternative]". What would they say to a peer after a month? |
| Accept | One sentence, outcome-first, different from the alternatives, repeatable by an early adopter. A high-level concept as an analogy ("X for Y") that lands in one breath |
| Refuse | Feature lists, adjectives ("secure, fast, scalable"), anything the maker would say but a customer would not. A UVP that is also true of the existing alternative |

## 4 · Solution

| | |
|---|---|
| Ask | For each problem, what is the smallest thing that solves it? What would you leave out of the first version? |
| Accept | One feature per problem, mapped one to one. Each feature is the minimum that tests the problem's assumption |
| Refuse | Features with no problem on the canvas. A solution written before the problem box is done. Architecture (that is later) |
| Rule | This box is deliberately small on the canvas. If it is the biggest box, the user is building, not learning |

## 5 · Channels

| | |
|---|---|
| Ask | How do you reach the early adopters this month, before anything exists? Which channel will scale later? |
| Accept | At least one channel that works now and is free or near-free (direct outreach, a community, a partner's list). A note on which channels are inbound vs outbound, free vs paid, direct vs automated |
| Refuse | "Marketing", "SEO", "word of mouth" with no first customer. A channel the user has never used |

## 6 · Revenue Streams

| | |
|---|---|
| Ask | What will the early adopter pay, in what unit, and what is the reference price (the existing alternative's cost)? Who signs? |
| Accept | A price with a unit and a payer. The reasoning from the existing alternative's cost. If "free", the moment and reason it becomes paid, written as an assumption |
| Refuse | "Freemium" with no conversion assumption. A price with no unit. Revenue from a segment not on the canvas |
| Note | Maurya's position: price is part of the product and should be tested in the solution interview, not deferred |

## 7 · Cost Structure

| | |
|---|---|
| Ask | What does it cost to run the experiments? The MVP? Per customer? Which costs scale with usage? |
| Accept | Fixed and variable costs, and the break-even customer count against the revenue box. Every paid API named with unit price, worst case per request and the ceiling that bounds it |
| Refuse | A cost structure with an unbounded per-request line. Costs of the full product rather than the MVP |

## 8 · Key Metrics

| | |
|---|---|
| Ask | What is the one number that tells you the engine is working? Where in AARRR does it sit? What would you do differently if it moved? |
| Accept | One or two metrics per AARRR stage that is live, each **actionable** (a change in it points to a cause) and accessible. A named activation event |
| Refuse | Vanity metrics (page views, sign-ups without activation, total users). Metrics nobody can read weekly |

## 9 · Unfair Advantage

| | |
|---|---|
| Ask | What do you have that cannot be copied or bought? (Cohen's definition.) |
| Accept | Insider information, a dream team, personal authority, an existing community, organic SEO rank, a network effect, a regulatory position. Or honestly blank |
| Refuse | Head starts, features, passion, "first mover", a partner that can sign with a competitor tomorrow |
| Note | Most early canvases leave this blank. Say so and move on; it is the one box that may fill in later |

## Cross-box tests

| Test | What it catches |
|---|---|
| Every Solution feature points at a Problem line | Feature creep on a canvas |
| Every Problem line has an Existing Alternative | Problems nobody suffers |
| The UVP is not true of the Existing Alternatives | A me-too product |
| Revenue unit matches how the segment buys | Pricing the wrong thing |
| Key Metrics include an activation event tied to the UVP | Measuring traffic instead of value |
| Cost Structure's variable line is bounded | Unbounded paid-API spend |
