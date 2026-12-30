> **Current status — 30 December 2026:** all seven client-corrected images are installed, the Part C filename exception is removed, and all 87 project tests pass. See [final release check](final_release_check_20261230.md). Earlier image-correction status below is historical.

# French JHS3 and BECE update — 29 December 2026

The implementation follows the client-confirmed Word/index and image-folder numbering. Gemini's different curriculum numbering is retained as source metadata and does not rename lesson/voice identities. JHS1 S3 remains L’Alimentation et la santé. JHS2 S2 SS2 remains four lessons.

## Delivered content

| Scope | Lessons | Audio files | Images | Guided tasks | Independent MCQs | Lesson quiz MCQs |
|---|---:|---:|---:|---:|---:|---:|
| French JHS1 | 64 | 508 | 316 | 224 | 274 | 640 |
| French JHS2 | 54 | 437 | 275 | 166 | 217 | 540 |
| French JHS3 | 48 | 384 | 240 | 152 | 200 | 480 |
| Total | 166 | 1329 | 831 | 542 | 691 | 1660 |

All French JHS3 lessons now use their own source content/media instead of placeholder English models. The unused blank fifth placeholder lesson in JHS3 S1 SS1 was removed: the source has four lessons. All 96 new JHS3 audio/image directories are declared in pubspec.yaml. Feedback, remediation and separate worked-example recordings were not imported. Existing scoring and progress persistence were preserved.

### Source-script and image placement

- All 48 JHS3 lesson manifests matched their Word-index identities, source URLs and audio-role sets. All 384 audio hashes and generation-script hashes match the supplied archive; the ZIP CRC was verified.
- All 384 JHS3 MP3s were fully decoded with FFmpeg and have positive durations. Original bytes were installed without conversion.
- All 240 explicit JHS3 narration scripts agree with source wording: 207 match after ordinary cleanup, while 33 differ only in non-spoken bullets, quote marks or spacing. All 144 assessment intros match their source intro sentence.
- The 240 original JHS3 images retain their Drive download hashes. All current French media were independently rehashed: 1329 audios (827,745,000 bytes) and 831 images (238,775,069 bytes).
- **JHS3 S4 SS1 L1:** source `P D.jpg` contains the verified Part C “Reacting and Asking Questions” illustration. The app explicitly pairs that original file with **Teach Part C.mp3**. The client correction table requests renaming the source image to `P C.jpg`; no remote source file was edited.
- The previously supplied JHS1 S3 SS1 L3 Teach Part B replacement remains installed. All recordings were not manually auditioned or independently transcribed; hash/script verification is not a pronunciation certificate.

## BECE objectives and theory

- Computing: explanations added to all 80 imported objectives.
- Creative Arts: all 80 detailed explanations copied verbatim from the client's `CAD BECE Past Questions by NaCCA Strand.docx`, matched by paper reference and answer index. The second Creative Arts DOCX has the same 965 non-table body paragraphs, but its answer tables provide option text instead of these explanations.
- Career Technology: explanations added to all 120 objectives. The two supplied Career DOCX files have identical SHA-256 hashes and were not imported twice.
- The 200 Computing/Career explanations are educational additions, distinguished from original source notes in `bece_objective_explanations.json`. All original notes, questions, options and answer keys were retained. Ambiguous source items are explicitly qualified and listed for client review.
- French BECE: all **42 document groups**, **1515 objectives with original answer explanations**, and **320 theory exam/exercise groups** imported. Multi-part theory answers remain together, with the complete original prompts/answers and source instructions. All **74 reading/cloze passage contexts** accompany every dependent objective.
- French BECE source curriculum codes are mapped through the approved Word numbering. Three groups with no source questions in either activity produce no empty BECE card. Existing BECE activities/scoring are reused; no BECE audio was added.

## Source-image quality findings

All 831 images were screened with local French/English OCR, dimensions, decoding and source-topic/part comparisons. All are 1254×1254; no overall unreadability/decode failure was found. OCR average confidence ranges down to approximately 0.723. Nineteen flagged/representative images were individually opened during this review; low overlap and spelling-dictionary flags were reviewed against source-topic text instead of being treated as automatic proof of an error.

**Nine confirmed source corrections across seven image files** are listed in `french_image_corrections_client.md`, including the handled Part C/P D filename issue, French spelling/accents, two English heading typos and a printed Lesson 2 label on a Lesson 1 image. The pixel-text mistakes remain in the original client JPEGs pending corrected artwork. All 831 per-image screen results and extracted text are available in `french_image_review.csv` and `french_image_ocr_review.json`.

This is not a claim that every small/decorative word in all 831 images was manually proofread. The supplied images must not be described as typo-free while the confirmed pixel-text corrections remain outstanding.

## Remaining source approvals

The French BECE DOCX contains 13 questions with repeated option text, including six whose correct text is repeated. The exact source/key was preserved and every item is listed in `french_bece_source_review_issues.json`. Computing COUNT and two Career wording/tool ambiguities are documented in `bece_source_review_client.md`. These source issues need client review; they were not silently “fixed” by changing a key or scoring behaviour.

## Verification

Expanded tests verify all 166 live French lesson bindings, all source quiz/practice fields, all 831 image decodes and all 2160 real bundled media loads, plus all 1515 French BECE objective fields/explanations, all 320 theory groups, every passage dependency, BECE controller identities, all 280 added explanations and original note retention. Existing Computing/Creative/Career BECE, title, image, maths, progress and quiz-state regressions are included. The final combined run status is recorded below after completion.

Static analysis of the new data/tests has no issues. No TestFlight archive/upload or physical-device pronunciation approval is claimed by this update.

**Final combined run: all 38 tests passed on 29 December 2026.** All 831 images decoded and all 2160 real audio/image bundle files loaded at their recorded byte sizes. `git diff --check` passed.
