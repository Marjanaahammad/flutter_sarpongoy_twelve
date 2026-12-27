# Creative Arts JHS1 audio replacement

Completed and verified on 22 December 2026.

Source: [JHS1 worksheet](https://docs.google.com/spreadsheets/d/1amzsVWuDmnFigXGL9qn8MYraLUg2S-tgs69Z4s856A8/edit) and the authorised [JHS1 Drive folder](https://drive.google.com/drive/folders/16J4f5Ds531NhYrWrIKZSeBboCOsAPtKO). Only JHS1 worksheet rows and descendants of this shared folder were used.

## Result

- Matched all 33 worksheet lesson links to their exact Strand / Substrand / Lesson folders inside the authorised JHS1 Drive tree.
- Installed all 384 source MP3 files at the existing local asset paths. Of these, 372 have different content and 12 already matched the source.
- Preserved all 33 local lesson folders, their original casing, and all 384 active filenames. No Dart code, asset declarations or app logic changed.
- Removed two old `(1)` duplicates that have no source counterpart and are not referenced by the app:
  - `JHS1_s1_ss3_L3/6. GUIDED PRACTICE(1).mp3`
  - `JHS1_s2_ss2_L4/9. Feedback (5-7)(1).mp3`
- A verified backup of all 386 original JHS1 files was saved before replacement at `/tmp/creative_arts_jhs1_audio_before_20261222.tar`. This is a temporary recovery copy, not a permanent project artifact.

## Filename matching

212 source filenames differ from existing app filenames only in presentation such as capitalization and the hyphen in `TEACH Part - A`. Each file was matched by the worksheet row, Drive folder ancestry, strand, sub-strand, lesson, audio role and sequence number. Source bytes were copied to the existing local filename; no files were renamed in Drive and no app references were changed.

## Validation

- Every download matched the source file size reported by Drive.
- All 384 files were identified as MP3 and had a positive duration.
- All 384 files were decoded from beginning to end with FFmpeg, with no decoding errors.
- Every installed file matched the SHA-256 checksum of its validated source download. Audio was not recompressed or converted.
- All 252 existing literal JHS1 audio paths in the Dart code still resolve with exact filenames.
- All 754 JHS2/JHS3 Creative Arts MP3s matched their original checksums.
- All 452 code and configuration files matched their pre-replacement checksums. Earlier BECE work was preserved.
- The Git audio diff contains exactly 372 changed JHS1 MP3s and the two planned duplicate removals.

The installed set totals 105,744,672 bytes (100.85 MiB), with 17624.112 seconds of audio. Validation confirms source-file mapping, byte integrity and decoding; it does not claim that every recording was manually listened to.

Full source URLs, worksheet rows, source/local filenames, durations, sizes, and old/new checksums are recorded in [the detailed manifest](creative_arts_jhs1_audio_replacement.json).

## Lesson coverage

| Strand | Sub-strand | Lesson | Local folder | MP3 files |
| --- | --- | --- | --- | --- |
| 1 | 1 | 1 | `JHS1_s1_ss1_L1` | 12 |
| 1 | 1 | 2 | `JHS1_s1_ss1_l2` | 12 |
| 1 | 1 | 3 | `JHS1_s1_ss1_L3` | 12 |
| 1 | 2 | 1 | `JHS1_s1_ss2_L1` | 11 |
| 1 | 2 | 2 | `JHS1_s1_ss2_l2` | 11 |
| 1 | 2 | 3 | `JHS1_s1_ss2_L3` | 11 |
| 1 | 3 | 1 | `JHS1_s1_ss3_L1` | 12 |
| 1 | 3 | 2 | `JHS1_s1_ss3_L2` | 12 |
| 1 | 3 | 3 | `JHS1_s1_ss3_L3` | 12 |
| 2 | 1 | 1 | `JHS1_s2_ss1_L1` | 12 |
| 2 | 1 | 2 | `JHS1_s2_ss1_L2` | 12 |
| 2 | 1 | 3 | `JHS1_s2_ss1_L3` | 12 |
| 2 | 1 | 4 | `JHs1_s2_ss1_L4` | 12 |
| 2 | 1 | 5 | `JHS1_s2_ss1_L5` | 12 |
| 2 | 1 | 6 | `JHS1_s2_ss1_L6` | 12 |
| 2 | 1 | 7 | `JHS1_s2_ss1_L7` | 12 |
| 2 | 1 | 8 | `JHS1_s2_ss1_L8` | 12 |
| 2 | 1 | 9 | `JHS1_s2_ss1_L9` | 12 |
| 2 | 2 | 1 | `JHS1_s2_ss2_L1` | 11 |
| 2 | 2 | 2 | `JHS1_s2_ss2_l2` | 11 |
| 2 | 2 | 3 | `JHS1_s2_ss2_L3` | 11 |
| 2 | 2 | 4 | `JHS1_s2_ss2_L4` | 11 |
| 2 | 2 | 5 | `JHS1_s2_ss2_L5` | 11 |
| 2 | 2 | 6 | `JHS1_s2_ss2_L6` | 11 |
| 2 | 2 | 7 | `JHS1_s2_ss2_l7` | 11 |
| 2 | 2 | 8 | `JHS1_s2_ss2_L8` | 11 |
| 2 | 2 | 9 | `JHS1_s2_ss2_L9` | 11 |
| 2 | 3 | 1 | `JHS1_s2_ss3_L1` | 12 |
| 2 | 3 | 2 | `JHS1_s2_ss3_l2` | 12 |
| 2 | 3 | 3 | `JHS1_s2_ss3_l3` | 12 |
| 2 | 3 | 4 | `JHS1_s2_ss3_L4` | 12 |
| 2 | 3 | 5 | `JHS1_s2_ss3_L5` | 12 |
| 2 | 3 | 6 | `JHS1_s2_ss3_L6` | 12 |
