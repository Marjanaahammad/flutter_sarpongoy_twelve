# BECE source items requiring client review

The new explanations preserve the supplied questions, option order and answer keys. The following ambiguities are in the supplied content; no unapproved answer-key or scoring changes were made.

- **Computing / JHS2 S2 SS4 / BECE 2025 Q23:** the answer key says `COUNT(A1:A10)` returns 10, but the question does not provide the cell contents. COUNT returns the number of numeric cells. The added explanation states that 10 requires all ten cells to contain numbers.
- **Career / JHS1 S2 SS1 / first objective, BECE 2024:** the supplied key chooses Compliant for “consistent and predictable properties”. Compliant materials are readily bent/shaped, but predictable properties alone do not uniquely identify that class. Please confirm the intended wording/key.
- **Career / JHS2 S3 SS1 / fifth objective, BECE 2026:** the source selects a sewing gauge for measuring armhole/neckline. A sewing gauge is appropriate for short measurements and allowances; full curved lengths normally require a flexible tape. Please confirm the intended task/key.
- **French BECE:** 13 source questions have repeated option text after ignoring case/extra whitespace; in six the keyed answer text is repeated. Exact questions/options and the client key remain unchanged. See `french_bece_source_review_issues.json` for every affected grade/strand/substrand and question.

The app's existing scoring logic was retained. Where identical options repeat the correct answer, the source's keyed letter remains the one recognised by that logic; the client should resolve these source questions before describing the set as ambiguity-free.
