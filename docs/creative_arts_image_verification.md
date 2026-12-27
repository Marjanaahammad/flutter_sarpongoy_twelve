# Creative Arts image replacement verification

Completed and verified on 23 December 2026.

Source: [shared correction folder](https://drive.google.com/drive/folders/1nZRaAvm_7zQf8eVJJFtu9wF8UIQv6tBj). Only the JHS 1, JHS 2 and JHS 3 correction-image folders were processed. Drive files were read only; they were not renamed or edited.

## Coverage

| Grade | Source images | Installed and source-matched |
| --- | --- | --- |
| JHS 1 | 6 | 6 |
| JHS 2 | 11 | 11 |
| JHS 3 | 16 | 16 |
| **Total** | **33** | **33** |

- Matched every source filename by grade, strand, sub-strand, lesson and image role.
- Source labels `PA`, `PB`, `PC` map to the existing `P1.jpg`, `P2.jpg`, `P3.jpg`; `HOOK` maps to `H.jpg`; `CO` maps to `CO.jpg`. Existing local casing is preserved.
- Copied the exact source JPEG bytes. No source image was resized, cropped, regenerated, recompressed or converted.
- All 33 images are 1254 × 1254 pixels and retain their original dimensions.
- All 33 source images were visually inspected on labelled review sheets before replacement. Review-sheet thumbnails are temporary previews; they are not installed assets.
- Replaced exactly the supplied 33 images. All 462 other Creative Arts images, including the seven BECE diagrams, remain byte-for-byte unchanged.
- All 1,138 Creative Arts audio files remain unchanged. Earlier audio and BECE work is preserved.
- No image files or folders were added, removed or renamed. All 488 literal curriculum image paths in the Dart code resolve.

## Existing image-reference correction

A pre-existing binding error was found in JHS2 / Strand 2 / Sub-strand 1 / Lesson 2: Teach Part A used `H.jpg`, the Hook image, rather than its own `P1.jpg`. Replacing `P1.jpg` alone would not have displayed the new Part A image in the app.

The only production-code change for this task corrects that single `imagePath` in `lib/features/home/screens/contents/data/all_learn_data.dart`. Hook continues to use `H.jpg`, and the Part A audio reference remains unchanged. All other existing code and configuration files match their pre-task checksums.

## Validation

- All 33 downloads matched the source byte sizes reported by Drive.
- All 33 originals passed JPEG verification and full Pillow decoding.
- Every installed JPEG matches the SHA-256 checksum of the validated Drive download.
- All 33 images are bound to the expected live lesson model and overview/Hook/Teach part.
- All 33 images loaded successfully from Flutter’s real asset bundle and decoded using Flutter at the original source dimensions.
- All three verification tests passed.
- Static analysis found no errors or warnings. The 342 pre-existing variable-naming style notices in the shared learn-data file remain unchanged; the new test file has no diagnostics.

```sh
flutter test --no-pub test/creative_arts_image_replacement_test.dart
```

A recovery backup of the 495 pre-task Creative Arts images is at `/tmp/creative_arts_images_before_20261223.tar`. This is temporary local recovery storage.

The [detailed manifest](creative_arts_image_replacement.json) records each source URL, local path, role, dimensions, byte size and old/new checksum.

## Exact replacements

| Grade | Strand | Sub-strand | Lesson | Role | Existing local image path |
| --- | --- | --- | --- | --- | --- |
| JHS 1 | 1 | 1 | 1 | teach_c | `assets/images/CreativeArts/JHS1_s1_ss1_L1/P3.jpg` |
| JHS 1 | 2 | 1 | 2 | teach_c | `assets/images/CreativeArts/JHS1_s2_ss1_L2/P3.jpg` |
| JHS 1 | 2 | 1 | 8 | teach_c | `assets/images/CreativeArts/JHS1_s2_ss1_L8/P3.jpg` |
| JHS 1 | 2 | 1 | 9 | teach_a | `assets/images/CreativeArts/JHS1_s2_ss1_L9/P1.jpg` |
| JHS 1 | 2 | 2 | 3 | teach_a | `assets/images/CreativeArts/JHS1_s2_ss2_L3/P1.jpg` |
| JHS 1 | 2 | 2 | 6 | hook | `assets/images/CreativeArts/JHS1_s2_ss2_L6/H.jpg` |
| JHS 2 | 1 | 1 | 2 | teach_b | `assets/images/CreativeArts/JHS2_s1_ss1_L2/P2.jpg` |
| JHS 2 | 1 | 3 | 3 | teach_a | `assets/images/CreativeArts/JHS2_s1_ss3_L3/P1.jpg` |
| JHS 2 | 2 | 1 | 2 | teach_a | `assets/images/CreativeArts/JHS2_s2_ss1_L2/P1.jpg` |
| JHS 2 | 2 | 1 | 8 | teach_a | `assets/images/CreativeArts/JHS2_s2_ss1_l8/P1.jpg` |
| JHS 2 | 2 | 2 | 1 | teach_b | `assets/images/CreativeArts/JHS2_s2_ss2_L1/P2.jpg` |
| JHS 2 | 2 | 2 | 2 | overview | `assets/images/CreativeArts/JHs2_s2_ss2_L2/CO.jpg` |
| JHS 2 | 2 | 2 | 4 | teach_c | `assets/images/CreativeArts/JHS2_s2_ss2_L4/P3.jpg` |
| JHS 2 | 2 | 2 | 7 | teach_a | `assets/images/CreativeArts/JHS2_s2_ss2_L7/P1.jpg` |
| JHS 2 | 2 | 2 | 7 | teach_c | `assets/images/CreativeArts/JHS2_s2_ss2_L7/P3.jpg` |
| JHS 2 | 2 | 3 | 1 | teach_b | `assets/images/CreativeArts/JHS2_s2_ss3_L1/P2.jpg` |
| JHS 2 | 2 | 3 | 4 | teach_a | `assets/images/CreativeArts/JHS2_s2_ss3_l4/P1.jpg` |
| JHS 3 | 1 | 1 | 3 | teach_a | `assets/images/CreativeArts/JHS3_s1_ss1_L3/P1.jpg` |
| JHS 3 | 1 | 1 | 3 | teach_b | `assets/images/CreativeArts/JHS3_s1_ss1_L3/P2.jpg` |
| JHS 3 | 1 | 2 | 3 | overview | `assets/images/CreativeArts/JHS3_s1_ss2_l3/CO.jpg` |
| JHS 3 | 1 | 2 | 3 | hook | `assets/images/CreativeArts/JHS3_s1_ss2_l3/H.jpg` |
| JHS 3 | 1 | 3 | 1 | teach_b | `assets/images/CreativeArts/JHS3_s1_ss3_L1/P2.jpg` |
| JHS 3 | 1 | 3 | 1 | teach_c | `assets/images/CreativeArts/JHS3_s1_ss3_L1/P3.jpg` |
| JHS 3 | 2 | 1 | 6 | teach_c | `assets/images/CreativeArts/JHS3_s2_ss1_L6/P3.jpg` |
| JHS 3 | 2 | 1 | 7 | teach_c | `assets/images/CreativeArts/JHS3_s2_ss1_l7/P3.jpg` |
| JHS 3 | 2 | 1 | 9 | overview | `assets/images/CreativeArts/JHS3_s2_ss1_L9/CO.jpg` |
| JHS 3 | 2 | 2 | 1 | teach_c | `assets/images/CreativeArts/JHS3_s2_ss2_L1/P3.jpg` |
| JHS 3 | 2 | 2 | 2 | teach_b | `assets/images/CreativeArts/JHS3_s2_ss2_l2/P2.jpg` |
| JHS 3 | 2 | 2 | 3 | teach_b | `assets/images/CreativeArts/JHS3_s2_ss2_l3/P2.jpg` |
| JHS 3 | 2 | 2 | 6 | teach_b | `assets/images/CreativeArts/JHS3_s2_ss2_l6/P2.jpg` |
| JHS 3 | 2 | 2 | 7 | teach_a | `assets/images/CreativeArts/JHS3_s2_ss2_L7/P1.jpg` |
| JHS 3 | 2 | 3 | 4 | teach_a | `assets/images/CreativeArts/JHS3_s2_ss3_l4/P1.jpg` |
| JHS 3 | 2 | 3 | 7 | teach_b | `assets/images/CreativeArts/JHS3_s2_ss3_L7/P2.jpg` |
