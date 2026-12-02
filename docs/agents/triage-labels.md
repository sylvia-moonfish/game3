# Triage Labels

The skills speak in terms of five canonical triage roles. This file maps those roles to the actual label strings used in this repo's issue tracker.

| Label in mattpocock/skills | Label in our tracker | Meaning                                  |
| -------------------------- | -------------------- | ---------------------------------------- |
| `needs-triage`             | `needs-triage`       | Intake issue: the user grills it before any work starts (see [Who opens ready issues](#who-opens-ready-issues)) |
| `needs-info`               | `needs-info`         | Waiting on reporter for more information |
| `ready-for-agent`          | `ready-for-agent`    | Fully specified, ready for an AFK agent  |
| `ready-for-human`          | `ready-for-human`    | At least one step needs a person (an account, a password, a payment, a judgement only the user makes); the body names those steps, and an agent does the rest |
| `wontfix`                  | `wontfix`            | Will not be actioned                     |

When a skill mentions a role (e.g. "apply the AFK-ready triage label"), use the corresponding label string from this table.

Edit the "Label in our tracker" column to match whatever vocabulary you actually use.

## Who opens ready issues

Only `/to-spec` and `/to-tickets` open an issue labelled `ready-for-agent` or `ready-for-human`.

Every other issue an agent opens is an **intake issue**, labelled `needs-triage` plus its session-role label below. That covers handoffs to another role and open questions left at the end of a session, from grilling or from any other work. Its body lists the questions or the outcome wanted, and the issue or PR it came from. A session that started from an issue opens its intake issues first, so its docs and PR can link them; a session that started from no issue opens its PR first, so each intake issue can link the PR. It carries no agent brief: the user grills it later, and that grilling writes the spec.

An intake issue never moves to a `ready-*` label itself. After its grilling it closes one of two ways:

- **Work to build**: `/to-spec` or `/to-tickets` opens the ready issues as sub-issues of the intake issue (or linked to it), and the intake issue closes with a comment pointing to them.
- **A decision or a fact**: when a PR records the answer, its body says `Closes #<n>`, and GitHub closes the issue on merge. Otherwise the issue closes with a comment naming the doc or commit that records the answer. When the grilling moves part of the question to a new issue, that new issue becomes a blocker of every issue the old one blocks (see **Blocking** in [issue-tracker.md](issue-tracker.md)), so they stay blocked once the old one closes.

An intake issue whose sub-issues are intake issues is an **intake parent**, such as one loop broken into questions. Grill its open sub-issues, one per session; it is never a final check. An intake issue opened while grilling one of them becomes another sub-issue of the intake parent when it decides part of the same loop or edits that loop's docs, so `/to-spec` on the parent never runs while it is still open; otherwise it stands alone. A question that waits on a loop not designed yet also stands alone ([Handoffs](roles.md#handoffs)), so it never holds back `/to-spec` on the current parent. When the user asks, `/to-spec` runs on the intake parent and links the spec to it rather than adding it as a sub-issue, so the intake questions stay apart from the ready work. The intake parent then closes as **Work to build** above.

A ready issue with sub-issues is a **parent**, such as a spec that `/to-tickets` split. Work its open sub-issues. Once the last one closes, a run on the parent is the **final check**: check every item of the parent's acceptance on current `main`: **Acceptance criteria** in a ticket, **Testing Decisions** and **User Stories** in a spec. Include the manual steps, since later sub-issues can break what an earlier one checked. Where an item promises a check fails, break its input, see the check fail, then restore the input. Then close the parent with a comment pointing to its sub-issues and giving each check's result. A final check changes no files unless a check fails: it ends in that closing comment, not a commit, whichever skill started the run. A failed check is a new sub-issue, and the parent stays open.

## Session-role labels

Separate from the triage labels above: every issue also carries the label of the session role (developer, designer, writer; see [roles.md](roles.md)) that owns the work. A session lists its queue with `gh issue list --label role:<role>`.

| Label            | Owner       |
| ---------------- | ----------- |
| `role:developer` | developer   |
| `role:designer`  | designer    |
| `role:writer`    | writer      |
