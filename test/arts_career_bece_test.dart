import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/data/bece_practice_data.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/data/bece_quiz_data.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/model/practice_model.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/model/quiz_model.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/widgets/bece_document_text.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/models/bece_progress_model.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/models/progress_model.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/repositories/bece_progress_repository.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/repositories/progress_repository.dart';
import 'package:flutter_sarpongoy_twelve/features/sidebar/controller/sidebar_controller.dart';

class _ProgressRepository extends ProgressRepository {
  @override
  Future<List<ActivityProgress>> getAllProgress() async => [];
}

class _BeceRepository extends BeceProgressRepository {
  @override
  Future<List<BeceProgress>> getAllProgress() async => [];
}

Map<String, dynamic> _quiz(QuizQuestion q) => {
  'question': q.question,
  'options': q.options,
  'correctIndex': q.correctIndex,
  'difficulty': q.difficulty,
  'explanation': q.explanation,
};

Map<String, dynamic> _theory(PracticeQuestion q) => {
  'scenario': q.scenario,
  'answer': q.answer,
  'explanation': q.explanation,
  if (q.tableHeaders != null) 'tableHeaders': q.tableHeaders,
  if (q.tableData != null) 'tableData': q.tableData,
  if (q.answerTableHeaders != null) 'answerTableHeaders': q.answerTableHeaders,
  if (q.answerTableData != null) 'answerTableData': q.answerTableData,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final fixture =
      jsonDecode(
            File(
              'test/fixtures/arts_career_bece_source.json',
            ).readAsStringSync(),
          )
          as Map<String, dynamic>;
  final records = (fixture['records'] as List).cast<Map<String, dynamic>>();
  final supplements =
      (jsonDecode(
                File(
                  'docs/bece_objective_explanations.json',
                ).readAsStringSync(),
              )['records']
              as List)
          .cast<Map<String, dynamic>>();

  test('every imported field matches the source character for character', () {
    final expectedKeys = records.map((r) => r['key'] as String).toSet();
    final actualKeys = {...beceQuizData.keys, ...becePracticeData.keys}
        .where(
          (key) =>
              key.startsWith('Creative Arts ') || key.startsWith('Career '),
        )
        .toSet();
    expect(actualKeys, expectedKeys);
    for (final r in records) {
      final key = r['key'] as String;
      expect(
        [
          for (final q in beceQuizData[key]?.questions ?? <QuizQuestion>[])
            _quiz(q),
        ],
        [
          for (var i = 0; i < (r['objectives'] as List).length; i++)
            {
              ...r['objectives'][i] as Map<String, dynamic>,
              'explanation': supplements.singleWhere(
                (e) => e['key'] == key && e['index'] == i,
              )['explanation'],
            },
        ],
        reason: '$key objectives: text, option order, answer key and notes',
      );
      expect(
        [
          for (final q
              in becePracticeData[key]?.questions ?? <PracticeQuestion>[])
            _theory(q),
        ],
        r['theory'],
        reason: '$key theory: every prompt, answer, note, table cell and image',
      );
    }
  });

  test('all 40 objective questions from each supplied paper are included', () {
    final art = beceQuizData.entries
        .where((e) => e.key.startsWith('Creative Arts '))
        .expand((e) => e.value.questions);
    final ref = RegExp(r'\[(202[45]) Q(\d+)\]');
    final byYear = <String, Set<int>>{'2024': {}, '2025': {}};
    expect(art, hasLength(80));
    for (final q in art) {
      final m = ref.firstMatch(q.question)!;
      expect(byYear[m[1]]!.add(int.parse(m[2]!)), isTrue);
      expect(q.options, hasLength(4));
      expect(q.correctIndex, inInclusiveRange(0, 3));
    }
    for (final set in byYear.values) {
      expect(set, {for (var i = 1; i <= 40; i++) i});
    }
    final career = beceQuizData.entries
        .where((e) => e.key.startsWith('Career '))
        .expand((e) => e.value.questions);
    expect(career, hasLength(120));
    for (final year in ['2024', '2025', '2026']) {
      expect(
        career.where((q) => q.question.contains('[BECE $year]')),
        hasLength(40),
      );
    }
  });

  test(
    'every answered theory sub-part remains in its original Question group',
    () {
      final totals = <String, int>{};
      for (final r in records) {
        final questions =
            becePracticeData[r['key']]?.questions ?? <PracticeQuestion>[];
        var count = 0;
        for (final q in questions) {
          count +=
              1 +
              RegExp(
                r'(^|\n\n)Answer:(?=\n\n|$)',
              ).allMatches('${q.answer}\n\n${q.explanation}').length;
        }
        expect(count, r['theoryParts'], reason: r['key'] as String);
        totals.update(
          r['course'] as String,
          (value) => value + count,
          ifAbsent: () => count,
        );
      }
      expect(totals, {'CREATIVE ARTS': 49, 'CAREER TECHNOLOGY': 73});
    },
  );

  test('source correction notes stay paired with the source answer keys', () {
    final art = beceQuizData.entries
        .where((e) => e.key.startsWith('Creative Arts '))
        .expand((e) => e.value.questions);
    final fourthDegree = art.singleWhere(
      (q) => q.question.contains('[2024 Q15]'),
    );
    expect(fourthDegree.options[fourthDegree.correctIndex], 'D flat');
    expect(fourthDegree.explanation, contains('source book key gives D'));
    final softer = art.singleWhere((q) => q.question.contains('[2025 Q21]'));
    expect(softer.options[softer.correctIndex], 'Diminuendo');
    expect(softer.explanation, contains('gradually louder'));
    final career =
        beceQuizData['Career JHS1 s2 ss3 - Smart and Modern Materials']!
            .questions
            .last;
    expect(career.options[career.correctIndex], 'modern materials.');
    expect(career.explanation, contains('textbook answer grid gives D'));
  });

  test(
    'both subjects load the correct numbered sub-strands in every grade',
    () async {
      Get.put<ProgressRepository>(_ProgressRepository());
      Get.put<BeceProgressRepository>(_BeceRepository());
      final controller = SidebarController();
      try {
        for (var grade = 1; grade <= 3; grade++) {
          controller.selectedGrade.value = 'JHS $grade';
          await controller.refreshCourses();
          for (final courseTitle in ['CREATIVE ARTS', 'CAREER TECHNOLOGY']) {
            final course = controller.courses.singleWhere(
              (c) => c.title == courseTitle,
            );
            final bece = course.strands.singleWhere((s) => s.title == 'BECE');
            final expected = records
                .where((r) => r['course'] == courseTitle && r['grade'] == grade)
                .toList();
            final seen = <String>{};
            for (final strand in bece.subStrands) {
              final s = int.parse(strand.title.split(' ').last);
              for (final lesson in strand.lessons) {
                final ss = int.parse(lesson.title.split(' ').last);
                final r = expected.singleWhere(
                  (r) => r['strand'] == s && r['subStrand'] == ss,
                );
                final key = r['key'] as String;
                seen.add(key);
                expect(
                  lesson.title,
                  'Sub-strand ${r['sourceSubStrand'].toString().split('.').last}',
                );
                expect(lesson.topic, key.split(' - ').last);
                expect(
                  lesson.quiz.questions.length,
                  (r['objectives'] as List).length,
                );
                expect(
                  lesson.practice.questions.length,
                  (r['theory'] as List).length,
                );
                if (lesson.quiz.questions.isNotEmpty) {
                  expect(lesson.quiz, same(beceQuizData[key]));
                }
                if (lesson.practice.questions.isNotEmpty) {
                  expect(lesson.practice, same(becePracticeData[key]));
                }
                expect(lesson.quizDoneDate, isNull);
                expect(lesson.practiceDoneDate, isNull);
                expect(lesson.isCompleted, isFalse);
              }
            }
            expect(seen, expected.map((r) => r['key']).toSet());
          }
        }
      } finally {
        controller.onClose();
        Get.reset();
      }
    },
  );

  testWidgets(
    'all seven original art diagrams render in sequence at narrow width',
    (tester) async {
      final answers = becePracticeData.entries
          .where((e) => e.key.startsWith('Creative Arts '))
          .expand((e) => e.value.questions)
          .map((q) => '${q.answer}\n\n${q.explanation}')
          .where((text) => text.contains('!['))
          .join('\n\n');
      final expectedImages = RegExp(
        r'!\[[^\]]*\]\((assets/[^)]+)\)',
      ).allMatches(answers).map((m) => m[1]!).toList();
      expect(expectedImages, hasLength(7));
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: SizedBox(
                width: 280,
                child: BeceDocumentText(
                  text: answers,
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final images = tester.widgetList<Image>(find.byType(Image)).toList();
      expect(
        images.map((image) => (image.image as AssetImage).assetName).toList(),
        expectedImages,
      );
      expect(tester.takeException(), isNull);
    },
  );
}
