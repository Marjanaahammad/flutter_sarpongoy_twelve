# Client-confirmed French source rules

Confirmed by the client through the user on 28 December 2026.

- Use the Word index and uploaded image-folder numbering as the source of truth for all French delivery identities and app placement. Gemini's differing strand/substrand numbers must not trigger a folder, audio or lesson renumbering. This confirms the existing implementation and voice-delivery convention.
- Keep JHS2 S4 SS1, SS2 and SS3 under those exact document identities.
- JHS1 Strand 3 is **L’Alimentation et la santé**. The sidebar already uses its uppercase display form, `L'ALIMENTATION ET LA SANTÉ`.
- Ignore the stray `B9.2.3.1.1` reference. JHS2 S2 SS2 remains four lessons at its existing document location; it must not be reassigned to JHS3 or renumbered from Gemini's headings.
- The client corrected JHS2 S4 SS1 L1's images. The current Drive folder has `CO.jpg`, `HOOK.jpg`, `P A.jpg`, `P B.jpg` and `P C.jpg`. The new Part B image shows General Quantities; Part C shows Quality. The downloaded original files were visually checked and installed locally. The temporary Part B text fallback and Part C filename exception were removed.

Image folder: https://drive.google.com/drive/folders/1mi3s5xHqH4943LQHEuTmt-TEjC4fgKvs

These decisions resolve the numbering, title, indicator-code ambiguity and missing-image questions. The user subsequently supplied the corrected JHS1 S3 SS1 L3 Teach Part B MP3; it is now installed in the existing lesson slot without conversion. No audio was regenerated or lesson folder renamed. The replacement was fully decoded, but no independent transcription/pronunciation review is claimed. French JHS3 and French BECE were subsequently implemented on 29 December 2026 under these same rules; see french_jhs3_bece_completion.md.

Validation after applying the client decisions: all 35 relevant tests passed; all 591 images decoded through Flutter and all 1,536 French audio/image files loaded from the real asset bundle. Dart analysis of the French data binding and tests reported no issues.
