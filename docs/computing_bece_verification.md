# Computing BECE verification

Verified on 19 December 2026 against a freshly downloaded copy of the [client document](https://docs.google.com/document/d/1LEVeBhlaISSoUvo47-YHXfi-gD30ui6UMJ3AkmMiwwY/edit).

## Content comparison

The fresh document's paragraph text and tables match the document used for the import. The compiled Dart models were compared independently against the fresh DOCX, question by question, in the correct grade/strand/sub-strand.

| Check | Result |
| --- | --- |
| Curriculum groups | All 42 matched |
| Objective questions | All 80 matched |
| Options, including their order | All 320 matched |
| Correct answer indexes | All 80 matched their source answer keys |
| Theory questions and answers | All 45 matched |
| Question references, marks and NaCCA indicators | Matched |
| Source notes | Both retained verbatim |
| Content tables | All four matched, cell by cell |
| Source diagrams | All five matched byte for byte |
| Text segments checked | 991 |
| Content characters checked | 70,215 Unicode characters |

Text comparisons use exact Unicode equality, including punctuation, spelling, spaces within paragraphs and code indentation. DOCX paragraphs are separated by blank lines in the app; A./B./C./D. labels use the existing quiz UI. Document page layout, introductory organisation text and the coverage summary are not reproduced as questions. The source table's merged “ABC JHS” heading is retained above the table. Source notes are kept as objective explanations. No educational answer was independently rewritten or corrected.

## Completion records inspected

The running device was the iPad Air 11-inch (M4) simulator. Its installed `com.sarpongoy.ilearnready` application's live SQLite databases were opened read-only.

- `bece_progress.db` had one Computing record: JHS 1, Strand 1, Components of Computers and Computer Systems, objectives.
- That record had 8 total questions, question index 0, and no first/latest score. It is incomplete. Its stored date was 19 December 2026; a stored progress date alone does not produce a completion badge.
- There were no JHS 2 or JHS 3 Computing BECE records in this app container.
- The separate normal curriculum database did contain completed Computing lessons in JHS 1–3. JHS 2 records include 12 October 2026. The existing normal-progress sync path can populate this database; the presence of a row alone does not establish whether it was originally entered locally or pulled from the backend.
- The BECE repository reads its separate local database; the current backend activity sync uses `ProgressRepository`, not `BeceProgressRepository`.
- The specific BECE card/date reported by the user has not yet been identified. Its visible label/date is needed to reconcile that observation with the inspected app container.

No live database records were inserted, updated, reset or deleted during verification.

## Existing progress limitations

These behaviors predate the Computing content import and were not changed:

1. The BECE table has no student/user ID. Records are matched by course, grade, strand, topic and activity type. A stored record cannot therefore prove which account created it.
2. The inspected logout/session-expiry/account-deletion cleanup clears the main curriculum database, but not the separate BECE database. BECE records can survive an account change.
3. Completion matching has no content version and does not compare the stored question count with the current question count. A previously completed BECE record with the same identifying fields can mark a newly changed question set as completed.

Relevant code: `lib/core/database/bece_database_service.dart`, `lib/features/progress/repositories/bece_progress_repository.dart`, `lib/features/sidebar/controller/sidebar_controller.dart` (`loadActualProgress`), and `lib/features/profile/screens/profile_screen.dart` (`logout`).

## Verification tests

All eight tests in `test/computing_bece_test.dart` passed, including three additional completion checks:

- Completed normal Computing activities do not complete BECE cards in any of the three grades.
- An incomplete BECE record with a date does not display completion.
- A matching completed BECE record with an old question count is accepted by the existing controller, reproducing the content-version limitation above.

The tests use in-memory repository substitutes and do not write to the simulator's databases. This verification changed tests and added this report; it did not change production completion logic or educational content.
