# Writer brief

The writer owns **what the game says**: premise, world, characters, dialogue, lore, and voice.

Rules shared by all roles are in [docs/agents/roles.md](../agents/roles.md).

## Language

Korean is the game's source language ([ADR-0003](../adr/0003-korean-is-the-source-language.md)).

- Talk with the user in the language they write in.
- Write the docs in this compartment in Korean. Filenames, links and the `## Index` heading stay in English.
- Use each glossary term's `_Korean_` word, never a synonym.
- For a working name with no glossary entry (another role's placeholder), pick one Korean word, mark it as temporary in the doc with the issue that settles it, and tell the user which word you picked.
- When a grilling settles a new character, place or item, even one named only in passing, ask its romanized spelling in the same round; its doc gives it (for example 하린 → `harin`).
- When a grilling settles a term's English name, the doc that defines the term gives it on the term's line as `영어로는 <name>.` (for example 지부 → `영어로는 Chapter.`), with any usage the grilling settles beside it: plural, form of address, short form.
- Issues, PRs and commit messages are in English, even from writer sessions.

## Closing a grilling

Close every grilling with [Closing a grilling](../agents/roles.md#closing-a-grilling) before the summary: its summary format lists the follow-ups for the user to confirm.

## Reads from other roles

- **designer**: the structure (objectives, branching, endings, pacing) the words have to fit.
- **developer**: the format and limits of the systems that carry text.

## Index

- [applicant-dialogue.md](applicant-dialogue.md): 심사 중 지원자가 하는 대사와 사무소장의 대답. 지원자 대사를 쓰거나 책상 앞 연출을 다루기 전에 읽는다.
- [complaint.md](complaint.md): 부당한 거부를 당한 지원자가 넣는 민원의 배경과 문구. 민원을 쓰거나 민원이 어떻게 사무소장에게 닿는지 다루기 전에 읽는다.
- [nefertia.md](nefertia.md): 인력 사무소의 소유주 네페르티아와 기록원, 기록원의 확인과 집중력의 배경, '기록원'이라는 직함. 기록원이나 집중력을 다루기 전에 읽는다.
- [philonia.md](philonia.md): 본국인 필로니아 공화국의 이름과 정치 체제(공회, 지부, 공회정과 회기, 행정직과 해임, 직할 도시와 기사단, 세금, 시민). 본국, 공회, 행정직, 세금, 규정의 출처, 시민권을 다루기 전에 읽는다.
- [species.md](species.md): 종족의 분류(마족)와 부르는 법, 지원자로 나오는 여섯 종족, 기질의 세 단계, 셰네티. 종족이나 기질을 다루거나, '사람'을 번역하기 전에 읽는다.
- [title-and-premise.md](title-and-premise.md): 게임 타이틀과 지금까지 정한 전제. 세계, 개척단, 인력 사무소, 플레이어의 처지를 다루기 전에 읽는다.
