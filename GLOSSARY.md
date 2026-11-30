# Noera

Noera is the project's codename. The public title is 노에라 인력 사무소, in English _Noera: Labour Agency_. It is a 2D game that combines a document-inspection puzzle, town management and visual-novel story. Every role (developer, designer, writer) uses these terms. Each term's _Korean_ line gives the one Korean word that Korean drafts and game text use for it.

## Language

### People

**Applicant**:
A person at the player's desk who has not yet been accepted or rejected.
_Avoid_: Worker (before acceptance)
_Korean_: 지원자

**Worker**:
An **Applicant** the player accepted as allowed to work in the area for that day, who can now be assigned to a **Gig**. A **Worker** does not necessarily live in the town. How the day starts over: [docs/designer/daily-cycle.md](docs/designer/daily-cycle.md).
_Korean_: 일꾼

**Branch Manager**:
The player character: the person running the **Labour Agency**'s office in the area the **Settlement Mission** was sent to.
_Avoid_: Office Chief, Agency Director, agent, overseer
_Korean_: 사무소장

**Registrar**:
The **Labour Agency** staff member beside the **Branch Manager** at the desk, who checks each **Applicant** the player accepts against the **Verdict**. How the check plays: [docs/designer/inspection.md](docs/designer/inspection.md).
_Avoid_: Verifier, checker, assistant
_Korean_: 기록원

### Organisations

**Settlement Mission**:
The group the home country sent to bring an unclaimed area formally under its rule.
_Avoid_: Expedition, colony
_Korean_: 개척단

**Labour Agency**:
A private business that joined the **Settlement Mission**, which inspects **Applicants** and assigns **Workers** to **Gigs**. The **Branch Manager** runs it in the area.
_Avoid_: Labor Office, employment agency, job center
_Korean_: 인력 사무소

### Play

**Inspection**:
One **Applicant**'s visit to the desk, from arrival until they leave, in which the player judges them.
_Korean_: 심사

**Review**:
The part of an **Inspection** from the handover of the **Documents** until the player hands them back to the **Applicant** or passes them to the **Registrar**, in which the player examines the **Documents** and judges. Handing them back or on gives the judgement. What runs during it: [docs/designer/inspection.md](docs/designer/inspection.md).
_Avoid_: puzzle
_Korean_: 검토

**Regulation**:
A condition, set by the home country, that an **Applicant**'s documents must meet for the **Applicant** to be accepted. How **Regulations** decide acceptance: [docs/designer/inspection.md](docs/designer/inspection.md).
_Avoid_: rule, requirement, criterion
_Korean_: 규정

**Document**:
A paper an **Applicant** submits at **Inspection**, showing facts that **Regulations** can judge. Every **Document** is of one kind from a fixed set, and every **Document** of a kind shows the same fields. The kinds: [docs/designer/inspection.md](docs/designer/inspection.md).
_Avoid_: papers, record, credential; 문서 in Korean
_Korean_: 서류

**Verdict**:
The outcome the **Regulations** give for an **Applicant**: accept or reject. It is separate from the player's judgement, which may differ from it.
_Avoid_: correct answer, ruling
_Korean_: 판정

**Focus**:
The **Registrar**'s capacity for checking accepted **Applicants** against the **Verdict**, which each check uses up. It is not magic. Since every **Worker** comes through a check, it also caps how many **Workers** a day can give. How it is spent and restored: [docs/designer/inspection.md](docs/designer/inspection.md).
_Avoid_: mana, magical resource, stamina; 마력 in Korean
_Korean_: 집중력

**Wrongful Rejection**:
A rejection without a correct reason: either the **Applicant**'s **Verdict** is accept, or it is reject but the **Regulation** the player named as the reason holds. No one catches it at the desk; what counts as a correct reason, and how it is penalised: [docs/designer/inspection.md](docs/designer/inspection.md).
_Avoid_: misjudgement, false rejection; 오판, 부당 거부 in Korean
_Korean_: 부당한 거부

**Patience**:
How long an **Applicant** will wait during the **Review** for the player's judgement before leaving. Each **Applicant** has their own. What happens when it runs out: [docs/designer/inspection.md](docs/designer/inspection.md).
_Korean_: 인내심

**Gig**:
A place in the town that a **Worker** can be assigned to.
_Avoid_: Workplace
_Korean_: 일거리

**Scene**:
One visual-novel-style dialogue sequence in the story.
_Korean_: 씬
