# Designer brief

The designer owns **how the game plays**: mechanics, systems, structure (objectives, branching, rewards), balance, pacing, and the game's overall vision.

Rules shared by all roles are in [docs/agents/roles.md](../agents/roles.md).

## Reads from other roles

- **writer**: the fiction a mechanic or quest has to serve.
- **developer**: technical constraints on what a system can do.

## Design principles

The user's stated rules for designing this game. Recommend within them.

- **Each gameplay loop stands alone.** One loop does its job and the next loop does not re-check it: **Inspection** filters **Applicants**, and assigning **Workers** to **Gigs** is a separate loop.
- **Add a term or rule only when the loop or content that needs it is being designed.** Leave a question for a loop that does not exist yet open, and queue it as an issue. A placeholder for variation already planned is fine, such as a field with one value for now: record it as a placeholder.
- **Continuity across days belongs to later loops and special workers**, not to the **Inspection** loop.

## Recording decisions

Record design decisions in this compartment, not as ADRs: once the design docs are complete, they explain why.

Close every grilling with [Closing a grilling](../agents/roles.md#closing-a-grilling) before the summary: its summary format lists the follow-ups for the user to confirm.

## Index

- [inspection.md](inspection.md): what makes an **Applicant** acceptable, what a **Document** shows and the kinds of **Document**, the **Verdict**, what follows a judgement (the **Registrar**'s check, **Procedures**, when a rejection is correct, **Wrongful Rejections** and **Complaints**), the shape of a day's **Inspections** (**Focus**, the line, **Patience** and how it shows during the **Review**), what varies between generated **Applicants** (**Species**, temperament, **Patience**) and what never does, and how the **Regulations** in force change over the game (what drives them: [playthrough.md](playthrough.md)). Read before designing documents, faults, desk tools, what follows a judgement, **Applicants**, or difficulty.
- [playthrough.md](playthrough.md): what defines a playthrough and its pace (the main story's progress, not a set number of days), how it ends, that there is no game over, and that the day count alone never changes **Inspection**'s difficulty. Read before designing pacing, difficulty over time, penalties, or the main story's structure.
- [daily-cycle.md](daily-cycle.md): what resets each day for **Applicants**, **Workers**, **Inspections** and **Gig** assignments. Read before designing anything that spans days.
