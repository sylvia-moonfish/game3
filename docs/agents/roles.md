# Session roles

Every session works as one **session role**, shortened to "role" in this file. It is distinct from the triage skill's "role", which is a triage state (see [triage-labels.md](triage-labels.md)). A role has a **compartment**: a folder under `docs/` that it owns, entered through its `README.md` brief.

| Role      | Compartment       | Owns                                                                   |
| --------- | ----------------- | ---------------------------------------------------------------------- |
| developer | `docs/developer/` | How the game is built: architecture, technical conventions, tooling    |
| designer  | `docs/designer/`  | How the game plays: mechanics, systems, structure, balance, pacing     |
| writer    | `docs/writer/`    | What the game says: premise, world, characters, dialogue, lore         |

## Taking a role

Take the role the user declares. When none is declared, infer it from the task and state which role you took in your first reply.

Then read that role's brief, plus the shared layer as [domain.md](domain.md) describes.

## The shared layer

`GLOSSARY.md` and `docs/adr/` belong to every role. Any role adds a term or an ADR the moment it is resolved. ADRs of every kind share the one numbered sequence.

`GLOSSARY.md` holds **definitions**: what a term means and how it relates to other terms. Rules about how a thing behaves (in play, in the story, in the code) go in the owning role's compartment, and the glossary entry may point there.

## Reading and writing

- **Write** only in your own compartment and the shared layer.
- **Record what the user stated.** A decision goes into a doc only in the form the user gave it. Where the user's reply replaced or narrowed your recommendation, only the reply is recorded. When you infer an answer from another answer (a chosen word implying a fact about the world, say), ask it as a question first, then record the reply. The decisions in a `ready-*` issue count as user-stated: only `/to-spec` and `/to-tickets` open those issues, from the user's grilling ([triage-labels.md](triage-labels.md#who-opens-ready-issues)). English game text in one is the exception: it counts only where the issue marks it as the user's wording ([conventions.md](../developer/conventions.md#translation)).
- **Read** your own compartment by default. Read another compartment when the task crosses into what that role owns.
- **Test for ownership**: a fact belongs to the role that would have to change the doc if the fact were wrong. For a quest, the designer owns objectives, branching and rewards; the writer owns its fiction and words; the developer owns how it is built.
- **Shipped in-game text** lives with the game's data files. The writer compartment holds drafts and reference material.

## Building the game

The user has design and story documents of their own. They are input to a grilling, not decisions: only what the user confirms in the grilling goes into a compartment or the shared layer, and where the two differ the grilling wins.

Every piece of the game goes through the same steps, one topic at a time:

1. A grilling of one intake issue by the role that owns it (designer, writer, or both in separate sessions). Before the first round, run `gh search issues "<term>" --repo sylvia-moonfish/noera --state open` for each of the topic's glossary terms, English and Korean. A question another open issue already asks joins the grilling, and that issue gets a comment at closing. Each round restates every open question in full, with its body and recommendation, including questions carried over from an earlier round.
2. One PR that records the outcome in the glossary and the owning compartment. Anything outside the topic becomes a new intake issue. Close the grilling first ([Closing a grilling](#closing-a-grilling)).
3. `/to-spec`, then `/to-tickets`, which open the `ready-*` issues.
4. A developer session builds them.
5. The user plays the result, and the feedback feeds the next grilling.

### Closing a grilling

Once the last round is answered:

1. Build the **follow-ups** list:
   - every question the grilling left open;
   - every line in another compartment that the decisions now contradict, narrow, or should point to;
   - every edit the docs need beyond the decisions themselves, such as bolding a term elsewhere in the doc or updating an index line.

   When a decision reverses an earlier issue's, also list every issue that issue's decision reached: `gh search issues "#<n>" --repo sylvia-moonfish/noera` finds every issue whose body or comments name it. Read each hit for a premise the reversal breaks.
2. Present the summary on its own in two parts, **Decisions** and **Follow-ups**, each follow-up naming how it is settled: a new intake issue, a comment on an open one, or an edit in this PR. Wait for the user to confirm it.
3. Settle each follow-up as [Handoffs](#handoffs) says: a new intake issue (one topic each), or a comment on an open one. Make each new issue a sub-issue of the intake parent where [triage-labels.md](triage-labels.md#who-opens-ready-issues) says so.
4. Write the docs from the confirmed summary, linking those issues. Every line you write traces to an item of the summary. A case the writing turns up that the summary does not cover goes to the user as a question before the PR opens. A line that reads two ways is such a case. Before the PR opens, check each new line against its item, keeping the summary's own words wherever it gives them.

Done when every follow-up names an issue or an edit in the PR.

## Handoffs

Issues are each role's queue: a session finds its work with `gh issue list --label role:<role>`. Anything a later session has to pick up goes there, labelled for the role that owns it (see [triage-labels.md](triage-labels.md)).

Both kinds of issue below are intake issues: label them `needs-triage`, never `ready-for-agent` or `ready-for-human`, and say where they came from (issue or PR). [triage-labels.md](triage-labels.md#who-opens-ready-issues) says why and how they close. Word each question by what must be decided, without a mechanism it might take.

- **Work for another role**: when your work leaves another role something to do (a gap or error in its doc, a decision it owns, follow-up work your change causes), open an issue for it and carry on. If it blocks the current task, tell the user as well. Describe the outcome the owning role must deliver: what the player sees, and when it is done. The owning role decides how it is built and checks how the engine behaves.
- **Your own open questions**: before a session ends with questions still open, open an issue for your own role that lists them.
- **A question that waits on another open issue** gets its own intake issue, blocked by that issue. Added to an issue that can be grilled sooner, it either holds that issue back or leaves it closing with the question still open.
- **A question that waits on a loop not designed yet**, one with no intake issue of its own, gets a standalone intake issue whose body first names that loop. The session that picks it up drafts the loop's intake issue with the user and moves the question under it as a sub-issue, rather than grilling the question.

A question that already belongs to an open intake issue needs no new one: comment on that issue with what it inherits from your work and the doc that records it.

## When docs disagree

Precedence, highest first:

1. ADRs
2. `GLOSSARY.md`
3. The owning role's compartment

A statement in any other compartment loses; open a handoff issue against the compartment that holds it.

When you add or change an ADR or a glossary entry, search the compartments for the term's English and Korean words and the rules it changed, and open a handoff issue for each one that now disagrees.

## Adding a role

Add a `docs/<role>/README.md` brief, a row in the table above, and a `role:<role>` label.

## Checking the structure

Run `python scripts/check_docs.py` to check these rules locally (index coverage, the role table, ADR numbering, relative links); CI runs it on every pull request.
