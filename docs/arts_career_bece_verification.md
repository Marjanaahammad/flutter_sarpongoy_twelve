# Creative Arts and Career Technology BECE verification

Implemented and verified on 19 December 2026 using the complete client documents:

- [Creative Arts and Design](https://docs.google.com/document/d/1Nt6CdHAwUldVhdLt1cEuFeec7DFnD0g56Ls1EWhRlAc/edit)
- [Career Technology](https://docs.google.com/document/d/1bmTaIi8DhF0k6m3pBYbdUB33SXMEc844ZcLi_Mf37CQ/edit)

## Imported content

| Subject | Grade | Objectives | Original theory question groups | Answered theory sub-parts |
| --- | --- | --- | --- | --- |
| Creative Arts and Design | JHS 1 | 35 | 14 | 20 |
| Creative Arts and Design | JHS 2 | 33 | 13 | 19 |
| Creative Arts and Design | JHS 3 | 12 | 6 | 10 |
| **Creative Arts total** | | **80** | **33** | **49** |
| Career Technology | JHS 1 | 35 | 13 | 21 |
| Career Technology | JHS 2 | 49 | 19 | 29 |
| Career Technology | JHS 3 | 36 | 15 | 23 |
| **Career total** | | **120** | **47** | **73** |

Related sub-parts remain together under their original `Question` heading. Every sub-part is included in the scenario before the answer is revealed; the complete answer preserves the original sub-part prompts as labels so the answers remain paired. The Creative Arts coverage summary counts 49 theory parts; Career Technology's contents table counts 47 grouped theory questions, which contain 73 separately answered parts. Neither count indicates missing content.

## Numbering and course wiring

- Source sub-strand `1.1` maps to Strand 1 / Sub-strand 1; `1.2` to Strand 1 / Sub-strand 2; `1.3` to Strand 1 / Sub-strand 3.
- Source `2.1`, `2.2`, `2.3` map to Sub-strands 1, 2, 3 within Strand 2.
- Omitted source sub-strands do not cause later numbers to shift. For example, JHS 3 Creative Arts begins with Sub-strand 2 under Strand 1, and Career Technology's Sub-strand 5 retains its number even when Sub-strand 4 has no questions in that grade.
- Existing course identifiers are preserved: `CREATIVE ARTS` and `CAREER TECHNOLOGY`. The existing generator normalises Career Technology to its `CAREER` data alias.
- The existing BECE maps, activities, scoring and progress logic are reused. Both subjects now enable their existing BECE generation path.

## Source fidelity

An independent read-only check compared compiled Dart data to the original DOCX paragraphs, question by question, including punctuation, case, internal spaces, option order, source references, answers, notes and table cells.

| Check | Creative Arts | Career Technology |
| --- | --- | --- |
| Curriculum groups | 14 matched | 49 matched |
| Objective options | 320 matched | 480 matched |
| Objective answer keys | 80 matched | 120 matched |
| Original objective notes | All 6 retained | The source note retained |
| Content tables | All 4 matched | Both matched |
| Embedded source images | All 7 matched byte for byte | No embedded images in source |
| Paper coverage | All 40 questions from 2024 and all 40 from 2025 | All 40 questions from each of 2024, 2025 and 2026 |

The supplied documents' correction notes and corrected keys are preserved as written; no alternative answers were invented. Career Technology's textual figure descriptions and drawing instructions remain intact. Creative Arts' curriculum-focus statements are preserved in the data comments and source fixture. Paragraph spacing and A/B/C/D labels follow the app's existing presentation; introductory booklet instructions, contents tables and page layout are not turned into exam questions.

The previous English, Computing and other subjects' data were checked against the files before this import and remain unchanged. The existing Computing source renderer was renamed to `BeceDocumentText` and reused for the new subjects, retaining literal source text and rendering the original diagrams in sequence.

## Tests

All **24 selected tests passed**:

```sh
flutter test --no-pub test/arts_career_bece_test.dart test/computing_bece_test.dart test/math_layout_compatibility_test.dart test/progress_update_test.dart test/independent_question_state_test.dart
```

The new tests cover every imported field against `test/fixtures/arts_career_bece_source.json`, all paper questions, all 122 theory sub-parts, correction-note/answer pairing, numbering and data identity in all six grade/subject combinations, absence of completion badges with empty progress, and all seven source diagrams at a narrow screen width. Computing rendering and progress regressions also passed.

No student progress was seeded, reset or deleted. Verification uses in-memory repository substitutes.

Static analysis found no errors. The pre-existing warnings and style notices in the shared sidebar and practice-screen files remain outside this content import.
