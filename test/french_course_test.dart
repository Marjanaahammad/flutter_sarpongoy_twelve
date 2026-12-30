import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/data/french_lesson_data.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/widgets/lesson_source_text.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/models/bece_progress_model.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/models/progress_model.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/repositories/bece_progress_repository.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/repositories/progress_repository.dart';
import 'package:flutter_sarpongoy_twelve/features/sidebar/controller/sidebar_controller.dart';
import 'package:flutter/material.dart';

class _Progress extends ProgressRepository {
  @override
  Future<List<ActivityProgress>> getAllProgress() async => [];
}

class _BeceProgress extends BeceProgressRepository {
  @override
  Future<List<BeceProgress>> getAllProgress() async => [];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final source =
      (jsonDecode(
                File(
                  'test/fixtures/french_jhs1_jhs2_jhs3_content.json',
                ).readAsStringSync(),
              )
              as List)
          .cast<Map<String, dynamic>>();

  test(
    'all 166 live lessons bind their own French content and media',
    () async {
      Get.put<ProgressRepository>(_Progress());
      Get.put<BeceProgressRepository>(_BeceProgress());
      final controller = SidebarController();
      var checked = 0;
      var guided = 0;
      var independent = 0;
      var quizzes = 0;
      final audios = <String>{};
      final images = <String>{};
      try {
        for (final grade in [1, 2, 3]) {
          controller.selectedGrade.value = 'JHS $grade';
          await controller.refreshCourses();
          final course = controller.courses.singleWhere(
            (c) => c.title == 'FRENCH',
          );
          expect(
            course.strands.where((s) => s.title != 'BECE'),
            hasLength(grade == 3 ? 7 : 6),
          );
          if (grade == 1) {
            expect(course.strands[2].subtitle, "L'ALIMENTATION ET LA SANTÉ");
          } else if (grade == 2) {
            expect(course.strands[1].subStrands[1].lessons, hasLength(4));
            expect(course.strands[3].subStrands, hasLength(3));
          }
          for (final row in source.where((r) => r['grade'] == grade)) {
            final strand = course.strands.singleWhere(
              (s) => s.title == 'Strand ${row['strand']}',
            );
            final ss = strand.subStrands.singleWhere(
              (s) => s.title == 'Sub-Strand ${row['substrand']}',
            );
            final lesson = ss.lessons.singleWhere(
              (l) => l.title == 'Lesson ${row['lesson']}',
            );
            final key = row['key'] as String;
            final audioRoot = 'assets/audio/french/$key/';
            final imageRoot = 'assets/images/french/$key/';
            expect(lesson.topic, row['title']);
            expect(
              lesson.getReady.overviewAudioPath,
              '${audioRoot}CHAPTER OVERVIEW.mp3',
            );
            expect(lesson.getReady.hookAudioPath, '${audioRoot}HOOK.mp3');
            expect(lesson.getReady.overviewImagePath, '${imageRoot}CO.jpg');
            expect(lesson.getReady.hookImagePath, '${imageRoot}HOOK.jpg');
            audios.addAll([
              lesson.getReady.overviewAudioPath,
              lesson.getReady.hookAudioPath,
              lesson.practice.audioPath,
              lesson.independentPractice.audioPath,
              lesson.quiz.audioPath,
            ]);
            images.addAll([
              lesson.getReady.overviewImagePath,
              lesson.getReady.hookImagePath,
            ]);
            expect(
              lesson.practice.audioPath,
              '${audioRoot}GUIDED PRACTICE.mp3',
            );
            expect(
              lesson.independentPractice.audioPath,
              '${audioRoot}INDEPENDENT PRACTICE.mp3',
            );
            expect(lesson.quiz.audioPath, '${audioRoot}QUIZ.mp3');
            final parts = (row['learn'] as List).cast<Map<String, dynamic>>();
            expect(lesson.learn.parts, hasLength(parts.length));
            for (var i = 0; i < parts.length; i++) {
              final part = lesson.learn.parts[i];
              final letter = parts[i]['part'];
              expect(part.audioPath, '${audioRoot}Teach Part $letter.mp3');
              audios.add(part.audioPath);
              expect(part.text, isNull);
              expect(part.imagePath, '${imageRoot}P $letter.jpg');
              images.add(part.imagePath);
            }
            final gp = (row['guided'] as List).cast<Map<String, dynamic>>();
            expect(lesson.practice.questions, hasLength(gp.length));
            for (var i = 0; i < gp.length; i++) {
              final q = lesson.practice.questions[i];
              expect(
                [q.scenario, q.answer, q.explanation],
                [gp[i]['scenario'], gp[i]['answer'], gp[i]['explanation']],
              );
            }
            final ip = (row['independent'] as List)
                .cast<Map<String, dynamic>>();
            expect(lesson.independentPractice.questions, hasLength(ip.length));
            for (var i = 0; i < ip.length; i++) {
              final q = lesson.independentPractice.questions[i];
              expect(
                [
                  q.question,
                  q.options,
                  q.correctIndex,
                  q.difficulty,
                  q.explanation,
                ],
                [
                  ip[i]['question'],
                  ip[i]['options'],
                  ip[i]['correctIndex'],
                  ip[i]['difficulty'],
                  ip[i]['explanation'],
                ],
              );
            }
            final quiz = (row['quiz'] as List).cast<Map<String, dynamic>>();
            expect(lesson.quiz.questions, hasLength(10));
            for (var i = 0; i < quiz.length; i++) {
              final q = lesson.quiz.questions[i];
              expect(
                [
                  q.question,
                  q.options,
                  q.correctIndex,
                  q.difficulty,
                  q.explanation,
                ],
                [
                  quiz[i]['question'],
                  quiz[i]['options'],
                  quiz[i]['correctIndex'],
                  quiz[i]['difficulty'],
                  quiz[i]['explanation'],
                ],
              );
              expect(q.options, hasLength(4));
              expect(q.correctIndex, inInclusiveRange(0, 3));
              expect(q.difficulty, isIn(const ['Easy', 'Medium', 'Hard']));
            }
            guided += gp.length;
            independent += ip.length;
            quizzes += quiz.length;
            checked++;
          }
        }
        expect(checked, 166);
        expect(guided, 542);
        expect(independent, 691);
        expect(quizzes, 1660);
        expect(audios, hasLength(1329));
        expect(images, hasLength(831));
        final yaml = File('pubspec.yaml').readAsStringSync();
        for (final path in [...audios, ...images]) {
          expect(File(path).existsSync(), isTrue, reason: path);
          final directory = '${path.substring(0, path.lastIndexOf('/'))}/';
          expect(yaml, contains('    - $directory'), reason: path);
          expect(path.toLowerCase(), isNot(contains('feedback')));
          expect(path.toLowerCase(), isNot(contains('remediation')));
        }
        expect(
          frenchLessonData.keys.where((k) => k.startsWith('JHS3')),
          hasLength(48),
        );
      } finally {
        controller.onClose();
        Get.reset();
      }
    },
  );

  test(
    'client-corrected quantities and quality images bind to their own parts',
    () {
      final lesson = frenchLessonData['JHS2_s4_ss1_L1']!;
      expect(lesson.learn.parts[1].text, isNull);
      expect(
        lesson.learn.parts[1].imagePath,
        'assets/images/french/JHS2_s4_ss1_L1/P B.jpg',
      );
      expect(lesson.learn.parts[1].audioPath, endsWith('/Teach Part B.mp3'));
      expect(lesson.learn.parts[2].text, isNull);
      expect(
        lesson.learn.parts[2].imagePath,
        'assets/images/french/JHS2_s4_ss1_L1/P C.jpg',
      );
      expect(lesson.learn.parts[2].audioPath, endsWith('/Teach Part C.mp3'));
    },
  );

  test('source revisions and shared reading passages survive import', () {
    final introductions = frenchLessonData['JHS1_s1_ss2_L4']!.quiz.questions;
    expect(introductions[6].correctIndex, 2);
    expect(introductions[9].options[3], contains("j'ai treize ans"));
    expect(introductions[9].correctIndex, 3);
    final house = frenchLessonData['JHS1_s2_ss1_L3']!.quiz.questions[8];
    expect(house.question, contains('à côté du garage'));
    expect(house.options[house.correctIndex], 'The outdoor terrace.');
    final school = frenchLessonData['JHS1_s2_ss2_L3']!;
    expect(school.practice.questions[2].scenario, contains('AVIS'));
    expect(school.quiz.questions[4].question, contains('Règlement intérieur'));
    expect(
      school.quiz.questions[8].question,
      contains('Dans notre collège à Ho'),
    );
    expect(
      school.quiz.questions[2].explanation,
      isNot(contains('Read Text 2')),
    );
    final timetable = frenchLessonData['JHS1_s4_ss4_L3']!.quiz.questions;
    expect(timetable[4].question, contains('Agenda de la Maison des Jeunes'));
    expect(timetable[8].question, contains('Horaires des Départs'));
    final writing = frenchLessonData['JHS1_s1_ss1_L4']!.quiz.questions[3];
    expect(writing.options[writing.correctIndex], 'Nous allons bien.');
    expect(
      writing.explanation,
      isNot(contains('Options B, C, and D feature incorrect')),
    );
  });

  test('all source images decode using Flutter image codec', () async {
    final report =
        jsonDecode(
              File(
                'docs/french_image_installation_manifest.json',
              ).readAsStringSync(),
            )
            as Map<String, dynamic>;
    final files = (report['files'] as List).cast<Map<String, dynamic>>();
    expect(files, hasLength(831));
    for (final f in files) {
      final bytes = await File(f['destination'] as String).readAsBytes();
      expect(bytes.length, f['size']);
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      expect(frame.image.width, f['width']);
      expect(frame.image.height, f['height']);
      frame.image.dispose();
      codec.dispose();
    }
  }, timeout: const Timeout(Duration(minutes: 3)));

  test(
    'every French audio and image is present in the real asset bundle',
    () async {
      for (final manifest in [
        'docs/french_audio_installation_manifest.json',
        'docs/french_image_installation_manifest.json',
      ]) {
        final report =
            jsonDecode(File(manifest).readAsStringSync())
                as Map<String, dynamic>;
        for (final raw in report['files'] as List) {
          final row = raw as Map<String, dynamic>;
          final bytes = await rootBundle.load(row['destination'] as String);
          expect(
            bytes.lengthInBytes,
            row['bytes'] ?? row['size'],
            reason: row['destination'] as String,
          );
        }
      }
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  testWidgets('the authorised text page preserves French accents and blanks', (
    tester,
  ) async {
    const text =
        'Part C\nÇa coûte ___ cédis. À bientôt !\nComparez : plus de / moins de.';
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: LessonSourceText(text: text)),
      ),
    );
    expect(find.text(text), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
