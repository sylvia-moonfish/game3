# Inspection

Read this before designing anything the player judges at the desk: documents, faults, the player's tools, or how a judgement plays out. Decided in #64; the rest of the loop is broken into questions under #63.

## What makes an Applicant acceptable

- An **Applicant** is acceptable when every **Regulation** in force holds for their documents. If any one fails, they are to be rejected.
- A **Regulation** can require a document, constrain a fact shown on a document, or require two or more documents to agree with each other.
- Any of these can be conditional: it applies only when a field on a **Document** has a given value, such as a work permit required only when the **Applicant**'s status is non-citizen. Decided in #65.
- Being qualified to work in the area and having complete documents are not separate checks: each is a kind of **Regulation**. An **Applicant** proves they are qualified through the documents they submit.
- **Regulations** judge only the documents the **Applicant** submits. That includes any they hold back until a **Procedure** asks for them: the **Verdict** judges every **Document** the **Applicant** holds, not only what is on the desk at first. Decided in #109; see [Procedures](#procedures).

## Documents

Decided in #65 and #79. The first version's **Documents**, statuses and fields are #103.

- The kinds of **Document** form a fixed catalogue. Every **Document** of a kind shows the same fields.
- This compartment names each kind by what it is for, such as "identity **Document**". Who issues it in the world, and its in-world name, are the writer's, in #72.
- Every field is a fact about the **Applicant** (name, **Species**…) or about the **Document** itself (date of issue, issuer, number). No field vouches for a third party, such as a sponsor or an employer.
- The game has a current date the player can see at the desk, so a field can be a date that **Regulations** check against it. Whether an expired **Document** is a kind of fault is #66.
- An **Applicant** may submit a **Document** that no **Regulation** in force concerns. It never affects the **Verdict**; the player has to judge that it can be ignored. Which extras an **Applicant** can plausibly bring is #80.

### The kinds

Decided in #79.

- The catalogue grows: kinds are added as the game's content needs them, and the kinds below are a starting set, not the full one.
- A kind can also first appear partway through a playthrough, following the difficulty curve. When and why is #106.
- **Application**: the main **Document**, with which an **Applicant** asks for work. Every **Applicant** always brings one, so a missing application is never a fault. The **Applicant** fills it in themselves, so its fields are their claim, and it has no issuer, number or expiry of its own; the other kinds back the claim, and are checked against it.
- **Status proof**: proves the **Applicant**'s status. Each status has its own kind of status proof.
- **Eligibility Document**: proves the **Applicant** may take work from the **Labour Agency**. That is not the same as being allowed to work in the area: a **Settlement Mission** member may be allowed to work only on behalf of the mission, and someone outside the mission may still take work from the **Labour Agency**. An **Applicant** of any status can hold one; **Regulations** decide who must bring it, as part of the difficulty curve in #106.
- The application has no work-related fields for now. If #94 adds some, no **Regulation** reads them, since **Inspection** does not check suitability for work. **Documents** that show what an **Applicant** can do, such as a guild or trade certificate, also wait for #94.

### Status

Decided in #65 and #79.

- An **Applicant** has a status, such as citizen of the home country or not, which decides which **Documents** apply to them.
- The application shows a status field, the **Applicant**'s claim. The kind of status proof they bring shows their actual status. A **Regulation** conditional on status reads the application's status field.
- Statuses come from the lore: the writer works out which statuses exist in the world and what they mean (#102), and the design turns them into play, merging or dropping any the desk need not tell apart (#103).

### The first version

The user's starting plan, to be confirmed in #103 once the lore exists:

- Three kinds: the application, a citizenship proof, and the eligibility **Document**.
- Citizenship is the only status. The application's status field still shows, reading citizen, as a placeholder for later statuses.
- The application shows basic identity information and the status field. The citizenship proof shows more detailed identity information, some of which, such as the name, can be cross-referenced with the application.

## The Verdict

- The **Regulations** always give each **Applicant** exactly one **Verdict**: accept or reject. No case is left to the player's discretion.
- The **Verdict** has only those two outcomes. There is no conditional or partial acceptance.
- The player's judgement may differ from the **Verdict**: the player can accept an **Applicant** the **Regulations** reject, or the reverse. What follows: [After a judgement](#after-a-judgement).

## After a judgement

Decided in #69; what a rejection reveals, and **Procedures**, in #109.

- A judgement is only accept or reject. The player gives no reason for a rejection.
- Every acceptance goes to the **Registrar**, who checks it against the **Verdict**. Her check is always right. She does not check rejections.
- Her check also fails an acceptance made while a **Procedure** called for on the desk was never performed, even when the **Verdict** is accept.
- Each check spends the same amount of the **Registrar**'s **Focus**, whatever its outcome.
- **Focus** refills at the start of every day.
- When **Focus** runs out, the **Inspection** part of the day ends ([A day's Inspections](#a-days-inspections)).

What follows each judgement:

| Judgement | Case | What follows |
| --------- | ---- | ------------ |
| Accept | **Verdict** accept, every **Procedure** called for performed | **Focus** is spent. The **Applicant** becomes a **Worker**. |
| Accept | **Verdict** reject, or a **Procedure** called for skipped | **Focus** is spent. The **Applicant** is rejected, and the **Registrar** tells the player every **Regulation** that failed and every **Procedure** left unperformed. |
| Reject | Some **Regulation** fails finally | Nothing follows. |
| Reject | No **Regulation** fails finally | A **Wrongful Rejection**. Nothing shows at the desk; the **Applicant** files a **Complaint**. |

An **Applicant** whose **Patience** runs out leaves, and that counts as a rejection: always a **Wrongful Rejection**, whatever their **Verdict** ([Patience](#patience)).

- So a wrong acceptance never produces a **Worker**: only a **Wrongful Rejection** outlasts the desk.
- A story route in which the player and the **Registrar** set aside a **Regulation** is #88.

### When a rejection is correct

- A rejection is correct when at least one **Regulation** fails finally. A failure is final when that kind of violation has no **Procedure**, or its **Procedure** was performed and did not fix it.
- A rejection with no final failure is a **Wrongful Rejection**, whatever the **Verdict**. So an **Applicant** with a missing **Document** (fixable by asking) and an expired one (final, say) can be rejected without asking, since the expired one settles it.
- It is one kind of mistake with one penalty (#87).
- This replaces the reason for a rejection decided in #86, and the harder steps planned on it (naming the fields that break a **Regulation**, naming every failing **Regulation**).

### Procedures

- A **Procedure** belongs to a kind of violation, not to each **Regulation**, and only some kinds have one. It is performed during the **Review**, before the judgement.
- For now there is one: asking for a missing **Document**. The **Applicant** either hands it over, which fixes the violation so the player goes on checking the rest, or does not have it, which makes the violation final. More kinds come with the faults (#66) and the desk tools (#67).
- A **Procedure** is valid exactly when the violation it addresses shows on the **Documents** on the desk, whatever the **Applicant** holds back. Asking for a **Document** is valid when a **Regulation** in force requires it and it is not on the desk, whether or not the **Applicant** turns out to hold it. Careful reading always avoids an invalid one.
- An invalid **Procedure** drops the **Applicant** to their next **Patience** step ([How Patience shows](#how-patience-shows)). There is no separate count. A walk-out caused this way is an ordinary walk-out.
- **Procedures** are in the smallest playable **Inspection** (#63). Invalid ones cost nothing until **Patience** is added.

### Complaints

- No rejection's result is revealed at the desk. Every **Wrongful Rejection** files a **Complaint**, walk-outs included, so a rejection without one was correct.
- A **Complaint** shows:
  - the **Applicant**'s portrait and name;
  - each skipped **Procedure**, with the violation it was for;
  - that they met every **Regulation**, only when their **Verdict** was accept.
- A walk-out's **Complaint** shows their portrait and name, and otherwise only that they were kept waiting until they left, with no skipped **Procedures** and nothing about the **Verdict**.
- The player sees the **Complaints** later, and the penalty is applied then. When that is waits for the design of the whole day; it and the penalty's form are #87. A **Complaint**'s fiction and wording: [docs/writer/complaint.md](../writer/complaint.md).

## A day's Inspections

Decided in #70.

- Each day brings a fixed number of **Applicants**, set at the start of the day. The desk shows how many are still waiting.
- The **Inspection** part of the day ends when the **Registrar**'s **Focus** runs out or no **Applicants** are left, whichever comes first. The player cannot end it earlier.
- There is no quota of **Workers**. **Focus** alone caps them: a day gives at most its **Focus** minus its wrong acceptances.
- The line is usually longer than **Focus** can cover, so a wrong acceptance spends a check a correct one could have used. **Applicants** still waiting when **Focus** runs out leave unjudged: no **Wrongful Rejection**, no penalty.
- There is no time limit on the day or on **Inspection** as a whole. The only clock is each **Applicant**'s **Patience**.
- An **Inspection** is one **Applicant**'s whole visit to the desk; its **Review** is the part between the handover and the judgement. Whether a day's run of **Inspections** gets a term of its own is #113.
- **Focus** is a whole number of checks. How much **Focus** and how many **Applicants** a day has are balance, left to the spec and playtesting.
- Both are the same every day for now. Whether they change over the playthrough is part of the difficulty curve, in #106 ([playthrough.md](playthrough.md#difficulty-over-a-playthrough)).

### Patience

- Each **Applicant** brings their own **Patience**, drawn from a range their temperament sets ([Generated Applicants](#generated-applicants)).
- **Patience** drains only during the **Review**, at the same rate for every **Applicant**: from the handover of the **Documents** until the player hands them back or passes them to the **Registrar**, the action that gives the judgement. The greeting, the handover, the **Registrar**'s check and what follows the judgement do not run against it. Decided in #100.
- **Procedures** happen during the **Review**, so **Patience** keeps draining while the player performs them.
- When it runs out, the **Applicant** leaves, and that counts as a rejection with no final failure, so always a **Wrongful Rejection** ([After a judgement](#after-a-judgement)). So waiting out a hard case is never safer than rejecting it.
- Nothing restores or pauses **Patience** for now. Whether a desk tool can is #67.
- **Patience** is left out of the smallest playable **Inspection** (#63), and added once the core loop plays.

#### How Patience shows

Decided in #100.

- Nothing shows the exact amount of **Patience** left. The player always has a rough sense of it from the **Applicant**'s lines, poses and expressions, and not knowing exactly is part of the pressure.
- **Patience** shows in a few steps, such as calm, restless and about to leave. Each step starts at a set share of that **Applicant**'s own **Patience**. How many steps there are and where they fall are balance, left to the spec.
- The last step, about to leave, always shows before the **Applicant** leaves.
- Poses and expressions always show the current step. Lines add to them, but the read never depends on them.
- Each step after the first has exactly one waiting line, said once when the **Applicant** reaches it. The handover line opens the first step. There are no other waiting lines. The lines themselves are the writer's ([applicant-dialogue.md](../writer/applicant-dialogue.md), #98).
- Every temperament uses the same poses and expressions at each step for now; an impatient **Applicant** only reaches each step sooner. Poses and expressions styled by temperament, for flavour or balance, are a placeholder for later. Waiting lines keep the voice #98 gives them, and **Looks** still follow **Species** and temperament ([What varies](#what-varies)).

## Generated Applicants

Decided in #71. People who are not procedurally generated are #24.

### A person behind the Documents

- Each generated **Applicant** is a person with a set of true facts, such as their name, **Species** and status. Their **Documents** are made from those facts, and show them except where a fault makes a **Document** differ. The kinds of fault, and whether one can change the true facts themselves (a forged **Document**, say), are #66.

### What varies

- **Species**: each **Applicant** has exactly one. It is a true fact that a **Document** can show, so **Regulations** can read it. Which **Document** shows it is #103; which **Species** appear as **Applicants**: [species.md](../writer/species.md).
- **Name**: a true fact, drawn from a name list, and shown on **Documents** like any other fact. Whether a list belongs to a **Species**, a culture or both is #122.
- **Status** and the other facts on their **Documents**: see [Status](#status); which fields each kind shows is #103.
- **Temperament**: one of three levels, impatient, even and patient (급함, 무난함, 느긋함; [species.md](../writer/species.md#기질)), drawn at random. Their **Species** skews the odds, so the lore that a species is impatient shows in its **Applicants**; other true facts may skew it later. It is a true fact that no **Document** shows, and the player sees it only through the **Applicant**, never as a label.
- **Patience**: drawn at random from a range set by their temperament.
- **Looks**: follow **Species** and temperament, and carry nothing else. How portraits are built is the developer's and the art's.
- What an **Applicant** says follows their temperament; the rest is #73.

Each **Species**' lean comes from the writer's lore (#122), turned into odds by the spec. The base odds favour even: it is the most likely level, and impatient and patient are less likely. A **Species** with no lean draws from the base odds, so no lean and a lean towards even give the same odds. A lean towards impatient or patient shifts the odds from the base towards that level. The numbers are balance, left to the spec. The **Patience** differences between temperaments stay a tendency the player can notice but never has to plan around: they present the lore, they do not add play.

### What never varies

- No trait outside the **Documents**, such as looks, temperament, speech or **Patience**, hints at the **Verdict**: each is drawn without regard to it. #77 may revisit this.
- Every **Applicant** has exactly one **Species** and brings at least one **Document**. Every one brings an application ([The kinds](#the-kinds)); the rest is #103, and extras are #80.
- **Patience** drains at the same rate for all; only its starting amount differs.
- A generated **Applicant** lasts one day. No generated person comes back on a later day; anyone who recurs is one of #24's.
- Generated **Applicants** carry no work-related traits, such as skills, strength or a trade. **Inspection** does not check suitability for work; what a **Worker** brings to a **Gig** is #94.

### The mix of Verdicts

- The game sets a target share of reject **Verdicts** for each day's line, rather than leaving it to chance. Its value is balance, left to the spec; how it changes over the playthrough is #106.

## Regulations over time

Decided in #68.

- The set of **Regulations** in force changes over the game. A change can add a **Regulation**, remove one, or alter one, such as changing a constraint's value or adding a condition to it.
- A change takes effect only between days. The set in force stays the same for the whole day, so every **Inspection** that day uses the same **Regulations**.
- The player can always see every **Regulation** in force, and is shown each change when it takes effect. How they are presented is #67.
- The day count alone never causes a change: the set changes with the playthrough's progress, and a playthrough has no set number of days ([playthrough.md](playthrough.md)). What exactly causes a change, and the shape of the difficulty curve, are #106.
- Other ways **Inspection** gets harder belong to their own questions: faults in #66, **Documents** in [The kinds](#the-kinds), #103 and #80. A day's **Focus** and line length: [A day's Inspections](#a-days-inspections).

## Open

- Whether **Regulations** may later judge more than the documents, such as the **Applicant** at the desk or a record of what they said. Left out for now to keep **Inspection** light beside town management; decided when that extension is designed, in #77.
