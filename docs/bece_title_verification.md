# BECE heading verification — 23 December 2026

## Corrected headings

The BECE strand headings inherit the normal course strand's `subtitle`. These three source-data corrections therefore fix both displays without changing strand IDs, sub-strand IDs, question data, scoring or progress keys.

| Course / grade / strand | Previous heading | Document heading now used |
| --- | --- | --- |
| Career Technology / JHS 1 / Strand 1 | PERSONAL HYGIENE AND FOOD HYGIENE | HEALTH AND SAFETY |
| Career Technology / JHS 1 / Strand 3 | TOOLS, EQUIPMENTS AND PROCESSES | TOOLS, EQUIPMENT AND PROCESSES |
| Career Technology / JHS 3 / Strand 5 | Designing and Making of Artefacts and Products | Designing and Making of Artefacts/Products |

Personal Hygiene and Food Hygiene remains Sub-strand 1 under Health and Safety.

## Scope and evidence

Fresh copies of the original client documents were read:

- [Career Technology](https://docs.google.com/document/d/1bmTaIi8DhF0k6m3pBYbdUB33SXMEc844ZcLi_Mf37CQ/edit)
- [Creative Arts and Design](https://docs.google.com/document/d/1Nt6CdHAwUldVhdLt1cEuFeec7DFnD0g56Ls1EWhRlAc/edit)
- [Computing](https://docs.google.com/document/d/1LEVeBhlaISSoUvo47-YHXfi-gD30ui6UMJ3AkmMiwwY/edit)

All 105 covered sub-strands in those documents were checked against the generated BECE model: both the parent strand heading and the sub-strand heading must match the document. Parent display case follows the existing UI; words and punctuation must match. Sub-strand display headings match the source strings exactly. The source heading fixture is `test/fixtures/bece_source_titles.json`.

All eight enabled BECE subjects were also checked across JHS 1–3: 24 course/grade combinations, 111 displayed strand groups and 267 displayed sub-strand headings. This broader structural check verifies that each BECE group retains its matching normal curriculum parent heading. For the five older subjects whose original documents were not supplied in this task, it is a structural check against the existing curriculum data, not a claim of an independent original-document comparison.

## Creative Arts Strand 3 and Strand 4 — unresolved

The currently available implementation contains two normal Creative Arts strands in each grade:

1. Design
2. Creative Arts

The original Creative Arts BECE document also has these two strand headings. Under Creative Arts, the implemented sub-strands are Media and Techniques, Creative and Aesthetic Expression, and Connections in Local and Global Cultures.

The audit examined all 108 locally available controller revisions across all local and remote-tracking references. Explicit Creative Arts curriculum maps contain two strands; older variants use different names but also contain two. The tracked audio/image history contains no Creative Arts JHS 1–3 paths for Strand 3 or Strand 4. The sidebar renders all entries in `course.strands`; no filtering condition hiding those strand numbers was found. The current audio task diff consists of JHS1 audio changes, not a Creative Arts curriculum deletion.

Consequently, Strand 3 and Strand 4 have **not** been reconstructed. Their previous titles and the branch/build/source containing their lessons are needed to restore the intended sections accurately. No empty placeholder sections or unrelated lesson/audio copies have been added.

## Validation

- A regression test first reproduced the reported Health and Safety mismatch.
- All 26 selected heading, BECE content, rendering and progress tests passed after the corrections.
- The 1,138 current Creative Arts audio files and both BECE question-data files were checksummed before and after this title fix; all 1,140 files remained unchanged.
- No student records or saved progress were reset or edited.

```sh
flutter test --no-pub test/bece_titles_test.dart test/arts_career_bece_test.dart test/computing_bece_test.dart test/math_layout_compatibility_test.dart test/progress_update_test.dart test/independent_question_state_test.dart
```
