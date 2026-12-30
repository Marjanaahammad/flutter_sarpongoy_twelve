# Final French image refresh and application regression check

Completed on 30 December 2026 against the current workspace. This report covers the French/BECE integration, source-to-asset identity, original English/Math comparison and the complete automated project test suite.

## Result

- **All 87 project tests passed** using `flutter test --no-pub`.
- All 831 current JPEGs were retrieved from the client's direct JHS1/JHS2/JHS3 Drive trees and hashed against their installed copies. Seven assets changed or were renamed; 824 have identical bytes to the prior reviewed files.
- All seven changed/renamed images were individually opened, checked against their source role and installed without editing/recompressing the client bytes. The nine historical correction requests are resolved by the current supplied artwork/filename.
- JHS3 S4 SS1 L1 now uses `P C.jpg` with Teach Part C audio. The temporary `P D.jpg` mapping and obsolete local filename were removed. Every French image now follows the same canonical CO/HOOK/P A/P B/P C/(P D where genuinely present) naming rule.
- All 166 lesson identities, all 831 expected image roles and all 1,329 audio-role paths match the approved Word-index grade/strand/substrand/lesson identities. All 2,160 media files load from the actual Flutter test asset bundle. All 831 images decode at the recorded original dimensions.
- All 1,329 unchanged MP3s were independently rehashed against their current source records. Audio bytes were not regenerated or converted.

Current image bytes: 238,719,310. Current audio bytes: 827,745,000.

## Word / Gemini / image sequence

The freshly downloaded Word index contains the same 42 label-to-URL pairs as the reviewed index. Its S/SS sequence remains authoritative. Gemini's differing curriculum numbers do not move or rename the delivery folders.

Forty-one Gemini shares were reread live, covering 162 lessons. Of these, 154 full raw responses match the original import fingerprints exactly. The other eight belong to the two conversations originally captured as rendered DOM; their source titles/part sequences and all source-generation script comparisons agree with the current raw responses. All 1,297 audio-role script comparisons for the live-captured lessons match after removing non-spoken formatting, citation markers and whitespace. The user-provided replacement clip is checked against its expected source script; this is not an independently produced spoken transcript.

The JHS1 document S1 SS5 share returned only the public app shell during this run. Its four lessons were checked using the previously reviewed source content and generation scripts retained in the fixtures/manifests. Their 20 image bytes are unchanged from the reviewed copies and their Word URLs, titles and asset-role sequence still match. No missing source content was invented, and no claim is made that this one conversation was freshly reread live.

The refreshed seven images were compared directly with the associated source content. Their concepts match the assigned lesson roles, including the absence-note structure, weather calendar, shopping hook and childhood hook/Part C. Exact folder/script/image identity is recorded per lesson and per image in the linked CSVs.

- `french_final_lesson_mapping_20261230.csv`: 166 lesson rows.
- `french_final_image_matching_20261230.csv`: 831 image/source-role rows.
- `french_final_source_matching_20261230.json`: source title/part checks and capture provenance.
- `french_final_audio_source_comparison_20261230.json`: 1,297 fresh-source script comparisons.

## Comparison with the original application

The original compiled BECE models were independently loaded from Git HEAD and compared with the current models:

- 155 original objective groups are unchanged in every field.
- 95 original objective groups have only the authorised Computing/Creative Arts/Career explanation enrichment. Their questions, option order, answer indices, difficulty and audio path remain unchanged.
- All 2,100 original theory questions across 210 groups remain unchanged, including prompts, answers, explanations and table data.
- English/Math baseline content was not rewritten. French uses the same controllers and BECE generation path; its literal-text rendering is scoped to French.

Receipt: `final_baseline_comparison_20261230.json`.

## Actual screen and behaviour checks

The obsolete generated counter smoke test was replaced with actual app screen tests. They instantiate the production QuizScreen and PracticeContentScreen with live course models and isolated in-memory progress repositories:

- English and Math baseline BECE flows at phone and iPad sizes.
- Computing, Creative Arts, Career Technology and French BECE flows in every grade at 375px and 1024px widths.
- Selecting answers, score calculation, unfinished-quiz resume, completed single-question re-attempt reset, visible result explanations and revealed theory answers.
- Long French BECE results at 320px, 375px and 1024px widths.
- Production LearnPartWidget media/control layout for English, Math and French normal lessons in all grades at phone and iPad sizes. Existing video-only Math lessons use the video-loading branch and verify the actual asset path; native video playback is not simulated by these widget checks.
- Existing progress/state, maths rendering, Computing/Creative/Career BECE source/title/diagram and Creative Arts image regressions.

All progress writes in these tests use substitutes, not the student's live database. No live account, progress record or backend data was reset or edited.

## Static analysis and boundaries

Whole-project `flutter analyze --no-pub` reports **zero errors**. It still reports the repository's existing non-error style/deprecation notices; the focused new/updated French data and screen tests report no issues. `git diff --check` passes. The per-diagnostic change-line comparison confirms that all 2,769 non-error notices (86 warnings and 2,683 informational notices) point to unchanged code; none point to new files or modified lines. See final_static_analysis_20261230.json.

These are automated production-widget and asset checks. No new native iOS archive/TestFlight upload, physical-device playback pass or independent French pronunciation certification is claimed. The source-document answer ambiguities previously recorded in `bece_source_review_client.md` remain source material rather than unapproved question/key edits in this image-refresh task.
