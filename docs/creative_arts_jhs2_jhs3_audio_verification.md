# Creative Arts JHS2 / JHS3 audio replacement

Verified on 24 December 2026.

Audio source: [shared Drive folder](https://drive.google.com/drive/folders/1RdBdV74OyEwPFxodgUKT1Z3PKYk1IT-K). Lesson mapping: JHS 2 and JHS 3 tabs of the [spreadsheet](https://docs.google.com/spreadsheets/d/1amzsVWuDmnFigXGL9qn8MYraLUg2S-tgs69Z4s856A8/edit).

## Result

| Grade | Lessons | Source MP3s | Changed | Already matched |
| --- | ---: | ---: | ---: | ---: |
| JHS2 | 34 | 376 | 376 | 0 |
| JHS3 | 34 | 378 | 378 | 0 |

All 754 original filenames and all 68 lesson folders were preserved. Source files were copied byte-for-byte without transcoding or audio generation. Total source size: 208,154,160 bytes; duration: 34,692.36 seconds.

## Mapping and limitations

Spreadsheet original voice-folder IDs require sign-in. Audio comes from the newly shared Drive copy, mapped uniquely by grade/strand/substrand/lesson, sequence and role. Original and copy file bytes could not be compared.

Existing local paths retained, including JHS3 S2 SS2 feedback (0-5)/(6-7) names mapped to source low/mid feedback (0-4)/(5-7) at the same sequence; no scoring logic changed.

The 18 feedback filename differences are confined to JHS3 Strand 2, Substrand 2, Lessons 1–9. Their existing low/mid feedback asset names were retained. Audio-role matching treats the low and middle feedback ranges as the same respective roles; source narration itself was not edited.

## Verification

- All 754 downloaded file sizes match the shared Drive metadata.
- All 754 files are MP3s with positive durations and decode completely using FFmpeg without errors.
- Every installed file matches the SHA-256 of its validated download.
- All 539 existing literal JHS2/JHS3 audio references resolve.
- All 384 JHS1 audio files are unchanged.
- All 946 snapshotted Dart, Creative Arts image and pubspec files are unchanged.
- No asset paths were added, removed or renamed.
- Flutter verification: **2 tests passed**. All 754 replacement MP3s load from the asset bundle at their source file sizes. All 68 generated Creative Arts lessons bind correctly to their 539 model audio paths (overview, hook, teach parts, guided practice, independent practice and quiz).

Validation establishes mapping, file integrity, decoding and application asset loading. It does not claim manual listening to every recording.

A verified temporary recovery backup of all 754 previous files is at `/tmp/creative_audio_23/jhs2_jhs3_before.tar`. Temporary files are not a permanent backup.

Full per-file source ID, source folder path, spreadsheet row, existing destination path, old/new SHA-256, duration and codec information is recorded in [the manifest](creative_arts_jhs2_jhs3_audio_replacement.json).

## Lesson comparison

| Grade | Strand | Substrand | Lesson | MP3s | Changed |
| --- | ---: | ---: | ---: | ---: | ---: |
| JHS2 | 1 | 1 | 1 | 12 | 12 |
| JHS2 | 1 | 1 | 2 | 12 | 12 |
| JHS2 | 1 | 1 | 3 | 12 | 12 |
| JHS2 | 1 | 2 | 1 | 12 | 12 |
| JHS2 | 1 | 2 | 2 | 12 | 12 |
| JHS2 | 1 | 2 | 3 | 12 | 12 |
| JHS2 | 1 | 3 | 1 | 12 | 12 |
| JHS2 | 1 | 3 | 2 | 12 | 12 |
| JHS2 | 1 | 3 | 3 | 12 | 12 |
| JHS2 | 2 | 1 | 1 | 13 | 13 |
| JHS2 | 2 | 1 | 2 | 12 | 12 |
| JHS2 | 2 | 1 | 3 | 12 | 12 |
| JHS2 | 2 | 1 | 4 | 13 | 13 |
| JHS2 | 2 | 1 | 5 | 12 | 12 |
| JHS2 | 2 | 1 | 6 | 12 | 12 |
| JHS2 | 2 | 1 | 7 | 12 | 12 |
| JHS2 | 2 | 1 | 8 | 12 | 12 |
| JHS2 | 2 | 1 | 9 | 12 | 12 |
| JHS2 | 2 | 2 | 1 | 9 | 9 |
| JHS2 | 2 | 2 | 2 | 9 | 9 |
| JHS2 | 2 | 2 | 3 | 9 | 9 |
| JHS2 | 2 | 2 | 4 | 9 | 9 |
| JHS2 | 2 | 2 | 5 | 9 | 9 |
| JHS2 | 2 | 2 | 6 | 9 | 9 |
| JHS2 | 2 | 2 | 7 | 9 | 9 |
| JHS2 | 2 | 2 | 8 | 9 | 9 |
| JHS2 | 2 | 2 | 9 | 9 | 9 |
| JHS2 | 2 | 3 | 1 | 11 | 11 |
| JHS2 | 2 | 3 | 2 | 11 | 11 |
| JHS2 | 2 | 3 | 3 | 11 | 11 |
| JHS2 | 2 | 3 | 4 | 11 | 11 |
| JHS2 | 2 | 3 | 5 | 11 | 11 |
| JHS2 | 2 | 3 | 6 | 11 | 11 |
| JHS2 | 2 | 3 | 7 | 11 | 11 |
| JHS3 | 1 | 1 | 1 | 9 | 9 |
| JHS3 | 1 | 1 | 2 | 9 | 9 |
| JHS3 | 1 | 1 | 3 | 9 | 9 |
| JHS3 | 1 | 2 | 1 | 12 | 12 |
| JHS3 | 1 | 2 | 2 | 12 | 12 |
| JHS3 | 1 | 2 | 3 | 12 | 12 |
| JHS3 | 1 | 3 | 1 | 12 | 12 |
| JHS3 | 1 | 3 | 2 | 12 | 12 |
| JHS3 | 1 | 3 | 3 | 12 | 12 |
| JHS3 | 2 | 1 | 1 | 12 | 12 |
| JHS3 | 2 | 1 | 2 | 12 | 12 |
| JHS3 | 2 | 1 | 3 | 12 | 12 |
| JHS3 | 2 | 1 | 4 | 12 | 12 |
| JHS3 | 2 | 1 | 5 | 12 | 12 |
| JHS3 | 2 | 1 | 6 | 12 | 12 |
| JHS3 | 2 | 1 | 7 | 12 | 12 |
| JHS3 | 2 | 1 | 8 | 12 | 12 |
| JHS3 | 2 | 1 | 9 | 12 | 12 |
| JHS3 | 2 | 2 | 1 | 12 | 12 |
| JHS3 | 2 | 2 | 2 | 12 | 12 |
| JHS3 | 2 | 2 | 3 | 12 | 12 |
| JHS3 | 2 | 2 | 4 | 12 | 12 |
| JHS3 | 2 | 2 | 5 | 12 | 12 |
| JHS3 | 2 | 2 | 6 | 12 | 12 |
| JHS3 | 2 | 2 | 7 | 12 | 12 |
| JHS3 | 2 | 2 | 8 | 12 | 12 |
| JHS3 | 2 | 2 | 9 | 12 | 12 |
| JHS3 | 2 | 3 | 1 | 9 | 9 |
| JHS3 | 2 | 3 | 2 | 9 | 9 |
| JHS3 | 2 | 3 | 3 | 9 | 9 |
| JHS3 | 2 | 3 | 4 | 9 | 9 |
| JHS3 | 2 | 3 | 5 | 9 | 9 |
| JHS3 | 2 | 3 | 6 | 9 | 9 |
| JHS3 | 2 | 3 | 7 | 9 | 9 |
