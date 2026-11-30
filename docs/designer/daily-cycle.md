# Daily cycle

Read this before designing anything that spans more than one day, or that touches who is an **Applicant** or a **Worker**. Decided in #21.

Each day starts over. Loops that carry state across days are not designed yet; they will add their own terms and rules. The day count does not define a playthrough or its difficulty: the main story's progress defines the playthrough, and difficulty changes with that progress ([playthrough.md](playthrough.md)).

## Workers

- Being a **Worker** lasts only the day the player accepted the **Applicant**. A **Worker** who comes back on a later day arrives as an **Applicant** and goes through a new **Inspection**.
- Within the day, being a **Worker** is never re-checked or revoked. **Inspection** does the filtering; assigning **Workers** to **Gigs** is a separate loop. The **Registrar**'s check of an acceptance is part of **Inspection**: it comes before the **Applicant** becomes a **Worker** ([inspection.md](inspection.md#after-a-judgement)).
- An assignment to a **Gig** lasts only that day. The next day brings new **Inspections** and new assignments.

## Inspections

- A person goes through at most one **Inspection** a day. A rejected **Applicant** does not come back the same day.
- How many **Applicants** a day brings and what ends the day's **Inspections**: [inspection.md](inspection.md#a-days-inspections). Decided in #70.
- The **Regulations** in force are the same for every **Inspection** in a day; they change only between days. Decided in #68; how they change: [inspection.md](inspection.md#regulations-over-time).
- Each **Inspection** treats the **Applicant** as someone the **Labour Agency** has never seen: earlier **Inspections** play no part in it. Most **Applicants** are procedurally generated, and no generated **Applicant** comes back on a later day ([inspection.md](inspection.md#what-never-varies), decided in #71).

## Open

These rules apply to everyone for now. A term for workers who are not procedurally generated, and any exceptions for them, wait for #24.
