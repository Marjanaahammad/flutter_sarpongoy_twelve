# French voice preparation analysis

Reviewed on 26 December 2026. This is an analysis, not a Claude prompt or an instruction to start generating audio. No application code or existing lesson assets were changed.

## Sources and scope

- Client index: https://docs.google.com/document/d/1NbapNB7bYS8NhcJKi9RfqL5bVF_pV6kk/edit
- Sample conversation: https://gemini.google.com/share/111b2bccaf70
- Read the complete index, the sample conversation's original master prompt, and all four complete lesson responses, including worked examples, practice, quiz, feedback, QA corrections and continuation messages.
- The sample is **JHS1 / Strand 1: Faire Connaissance / Substrand 1: Saluer et prendre congé**. Its four lessons are listening, speaking/interacting, reading/comprehending and writing/exchanging greetings and farewells. These titles match the first four French lesson titles in the existing controller.
- The other 41 linked conversations were indexed, not read. Do not generalise the sample's number of teach parts or lessons to them.

| Grade | Document strands | Substrand chat links | Existing controller strands / substrands |
| --- | ---: | ---: | --- |
| JHS1 | 6 | 16 | 6 / 16 |
| JHS2 | 6 | 14 | 6 / 14 |
| JHS3 | 7 | 12 | 7 / 12 |

The three groups are grades, not three strands. There are 42 indexed substrand conversations. A chat can contain multiple lessons; a chat must not be assumed to equal one lesson.

## Existing audio workflow: verified facts

Inventoried all eight existing subject roots and probed representative existing audio metadata. Counts below include only MP3/M4A files and actual audio-containing leaf folders, not a guarantee of distinct active curriculum lessons. Legacy duplicates and variants exist.

| Subject root | Audio files | Audio-containing folders |
| --- | ---: | ---: |
| english | 1517 | 153 |
| science | 2083 | 182 |
| social_studies | 659 | 55 |
| math | 316 | 36 |
| RME | 802 | 69 |
| career | 1628 | 138 |
| computing | 1738 | 148 |
| CreativeArts | 1138 | 101 |

The recurring roles are overview, hook, teach parts, guided practice, independent practice, quiz, score-band feedback, and closing. Actual sets differ: some lessons have two, three or four teach parts; some have no separate teach recordings. Numbering therefore varies. File extensions and naming conventions differ across old subjects. Do not force every new lesson into a 12-file template, or rename M4A files to MP3 without conversion.

Existing examples include `assets/audio/CreativeArts/JHS2_s2_ss1_L1/1. CHAPTER OVERVIEW.mp3`, `3. Teach Part A.mp3`, `6. GUIDED PRACTICE.mp3`, `8. QUIZ.mp3`, three feedback files, and `12. Chapter Closing.mp3`. English has legacy folder names such as `4. JHS2 S1 SS1 L4` and M4A files. Grade, strand, substrand, lesson, role and source identity are more reliable than copying one subject's spelling.

Application binding is explicit:

- `all_get_ready_data.dart` supplies separate `overviewAudioPath` and `hookAudioPath`; `GetReadyController` loads the selected path.
- `all_learn_data.dart` supplies `LearnModel.parts`, each with its own `audioPath`; `LearnController` loads the current part.
- Guided practice, independent practice and quiz have separate model audio paths loaded by their controllers.
- Existing score-band feedback/closing files on disk are not proof they are played by the current lesson code. The inspected quiz model has one audio path, and the quiz controller loads that quiz audio; its feedback message method returns text. Do not claim feedback/closing playback wiring merely from filenames.
- Source code and binary metadata do not establish the previous developers' exact TTS provider, voice ID, model or generation settings. Those were not verified.

## Recording scope after client clarification

The client's subsequent clarification supersedes the initial eligibility analysis and conflicting source instructions. Record only explicit audio narration scripts, plus the intro audio for Guided Practice, Independent Practice and Quiz. Do not record Worked Examples or any feedback. Language tags are cues within eligible speech; they do not override these exclusions.

| Source section | Final selection |
| --- | --- |
| Chapter Overview | Audio Narration Script only; exclude Student Text. |
| Hook | Audio Narration Script only; exclude Classroom Setting. |
| Teach A/B/C/etc. | Full Detailed Audio Narration Script of each actual part. |
| Worked Examples | Exclude, including every language-tagged dialogue. Do not append to Teach audio. |
| Guided Practice | Intro only; exclude tasks, model answers and explanations. |
| Independent Practice | Intro only; exclude questions, choices and answers. |
| Quiz | Intro only; exclude all questions, options, answers and explanations. |
| Feedback Text and feedback narration | Exclude all score bands and all feedback scripts. |
| Remediation narration | Exclude. Do not rename it as closing. |
| QA, citations, confidence and continuation messages | Exclude. |
| Separate closing | None in the reviewed sample; do not invent one. |

Each of the four sample lessons has five explicitly labelled narration scripts: Overview, Hook and Teach A/B/C. It also has three source assessment instruction lines that can serve as intro candidates. These lines are not separately labelled Audio Narration Script. Retain their exact text for the intro decision; do not invent, expand or copy an unrelated subject's intro wording.

The expected delivery structure is eight audio roles per sample lesson if those three source instruction lines are used: twenty explicit narration scripts plus twelve intro candidates across four lessons. These eight roles differ from the initial eight candidates, which had included feedback and omitted assessment intros. No feedback recording remains eligible.

Evidence for the earlier app workflow: `PracticeController.startPracticeSequence`, `IndependentController.startIndependentSequence` and `QuizController` load one model audio before assessment questions. The representative Creative Arts JHS1 S1 SS1 L1 recordings are 13.848 seconds (guided), 7.728 seconds (independent) and 8.4 seconds (quiz). This verifies file duration and the intro-before-questions code flow, not a manual transcription of those recordings.

The source's uppercase `[ENGLISH]` and `[FRENCH]` identify language boundaries within selected scripts. Do not speak tag labels or citation markers. Preserve actual spoken text, accents, repeat-after-me repetitions and deliberate spelling sequences such as `B-O-N-J-O-U-R`.

## Concrete source issues requiring care

1. **Tags appear outside narration headings.** Lesson 1 Part A includes tagged worked-example dialogue with Madame Addo and Kwame. The client has now explicitly excluded all such Worked Examples; omission from recordings is intentional. Never include them merely because they contain language tags.
2. **Missing return-to-English tags.** Lesson 3 Part A contains `[FRENCH] Bonjour, Madame[cite: 2]. In more formal letters, you will see the word ...`. The English sentence follows without an ENGLISH tag. Lesson 4 has similar transitions. A tag-only splitter would label English narration as French. Preserve the source and flag the language-boundary issue; do not silently rewrite the educational wording.
3. **All feedback is now excluded.** Do not record the score-band Feedback Text, even if it includes French or has language tags. The later client instruction overrides the earlier request to record normal feedback.
4. **Remediation is explicitly tagged but excluded.** Each sample lesson has a final ENGLISH narration under Remediation & Feedback Path. Do not record it simply because it is tagged, and do not rename it Chapter Closing.
5. **Pronunciation hints versus spelling instruction.** On-screen hints such as `bon-ZHOOR` are not narration. Lesson 4's deliberate letter-by-letter spelling and explanations of accents ARE narration and must remain.
6. **QA is not reliable certification.** Lessons 1, 3 and 4 contain option/key reordering instructions in QA after the quiz body. They are not voice scripts, but they demonstrate why a model's 10/10 self-check cannot replace source verification. Log these if content implementation is later requested; do not alter quizzes during this audio-analysis task.
7. **French is not yet audio-integrated.** `assets/audio/french` contains no audio. The controller has French curriculum titles, but no French-specific lesson-data assignments were found in its generation method; default models point to English assets. Saving French files alone will not complete app integration. No integration change is made here.
8. **Existing placeholder topic.** JHS3 Strand 1 Substrand 1 currently has an empty fifth topic in the controller. An empty topic must not become an invented lesson/audio folder. Actual chat lesson headers must be checked before generating a manifest.

## Preparation constraints for the later prompt

Use a local preparation tree such as `French/JHS 1/Strand 1/Substrand 1/Lesson 1/`. This is a proposed delivery organisation, not an assertion that these directories already exist on Drive or that the app uses this exact tree. Maintain an explicit manifest for grade, strand, substrand, lesson title, role, source chat, source heading and final local filename. App-compatible flattened names can be mapped later without losing that identity.

Keep exact source text and a cleaned TTS version separately, with a recorded explanation for every removed tag/citation and any approved language-boundary correction. Never paraphrase, translate, summarise, invent missing scripts or overwrite a different lesson's file. Verify the final mixed-language recording by listening, especially short switches, accents and Lesson 4 letter spelling. The current ElevenLabs UI, selected voice and model have not been inspected or tested in this session; pronunciation quality is not established by this analysis.

No recordings, final filenames or Claude automation prompt have been produced. Worked-example placement is resolved: exclude them entirely. Assessment intro candidates are identified exactly in the manifest; they must not expand into question narration.

Detailed source index, per-block hashes and recording-candidate metadata: [french_voice_analysis_manifest.json](french_voice_analysis_manifest.json).
