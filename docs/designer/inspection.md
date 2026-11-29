# Inspection

Read this before designing anything the player judges at the desk: documents, faults, the player's tools, or how a judgement plays out. Decided in #64; the rest of the loop is broken into questions under #63.

## What makes an Applicant acceptable

- An **Applicant** is acceptable when every **Regulation** in force holds for their documents. If any one fails, they are to be rejected.
- A **Regulation** can require a document, constrain a fact shown on a document, or require two or more documents to agree with each other.
- Any of these can be conditional: it applies only when a field on a **Document** has a given value, such as a work permit required only when the **Applicant**'s status is non-citizen. Decided in #65.
- Being qualified to work in the area and having complete documents are not separate checks: each is a kind of **Regulation**. An **Applicant** proves they are qualified through the documents they submit.
- **Regulations** judge only the documents the **Applicant** submits.

## Documents

Decided in #65. Which kinds exist and the fields of each are #79.

- The kinds of **Document** form a fixed catalogue. Every **Document** of a kind shows the same fields.
- This compartment names each kind by what it is for, such as "identity **Document**". Who issues it in the world, and its in-world name, are the writer's, in #72.
- Every field is a fact about the **Applicant** (name, species…) or about the **Document** itself (date of issue, issuer, number). No field vouches for a third party, such as a sponsor or an employer.
- The game has a current date the player can see at the desk, so a field can be a date that **Regulations** check against it. Whether an expired **Document** is a kind of fault is #66.
- An **Applicant** has a status, such as citizen of the home country or not, which decides which **Documents** apply to them. It is a field on a **Document**, so **Regulations** can read it. What the statuses are and mean in the world is #72.
- An **Applicant** may submit a **Document** that no **Regulation** in force concerns. It never affects the **Verdict**; the player has to judge that it can be ignored. Which extras an **Applicant** can plausibly bring is #80.

## The Verdict

- The **Regulations** always give each **Applicant** exactly one **Verdict**: accept or reject. No case is left to the player's discretion.
- The **Verdict** has only those two outcomes. There is no conditional or partial acceptance.
- The player's judgement may differ from the **Verdict**: the player can accept an **Applicant** the **Regulations** reject, or the reverse. What follows: [After a judgement](#after-a-judgement).

## After a judgement

Decided in #69.

- Every acceptance goes to the **Registrar**, who checks it against the **Verdict**. Her check is always right.
- Each check spends the same amount of the **Registrar**'s **Focus**, whatever its outcome.
- **Focus** refills at the start of every day.
- When **Focus** runs out, the **Inspection** part of the day ends. This is provisional until #70 decides the shape of a day's **Inspections**, along with how much **Focus** the **Registrar** has and whether it grows.

What follows each judgement:

| Judgement | **Verdict** | What follows |
| --------- | ----------- | ------------ |
| Accept    | Accept      | **Focus** is spent. The **Applicant** becomes a **Worker**. |
| Accept    | Reject      | **Focus** is spent. The **Applicant** is rejected, and the **Registrar** tells the player every **Regulation** that failed. |
| Reject    | Reject      | Nothing follows. |
| Reject    | Accept      | A **Wrongful Rejection**. Nothing shows at the desk; it is recorded, and the player is penalised later. |

- So a wrong acceptance never produces a **Worker**: only a **Wrongful Rejection** outlasts the desk.
- When and how a **Wrongful Rejection** is penalised, and whether and when the player learns of it, are #87.
- How the player gives a reason for a rejection is #86.
- A story route in which the player and the **Registrar** set aside a **Regulation** is #88.

## Regulations over time

Decided in #68.

- The set of **Regulations** in force changes over the game. A change can add a **Regulation**, remove one, or alter one, such as changing a constraint's value or adding a condition to it.
- A change takes effect only between days. The set in force stays the same for the whole day, so every **Inspection** that day uses the same **Regulations**.
- The player can always see every **Regulation** in force, and is shown each change when it takes effect. How they are presented is #67.
- What causes a change (the passing days, the player's choices, the main story's progress), whether the run of days is finite, and the shape of the difficulty curve are #83.
- Other ways **Inspection** gets harder belong to their own questions: faults in #66, a day's **Applicants** in #70, **Documents** in #79 and #80.

## Open

- Whether **Regulations** may later judge more than the documents, such as the **Applicant** at the desk or a record of what they said. Left out for now to keep **Inspection** light beside town management; decided when that extension is designed, in #77.
