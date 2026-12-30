import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/data/bece_practice_data.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/data/bece_quiz_data.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/widgets/bece_document_text.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/models/bece_progress_model.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/models/progress_model.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/repositories/bece_progress_repository.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/repositories/progress_repository.dart';
import 'package:flutter_sarpongoy_twelve/features/sidebar/controller/sidebar_controller.dart';

class _EmptyProgressRepository extends ProgressRepository {
  final List<ActivityProgress> records;

  _EmptyProgressRepository([this.records = const []]);

  @override
  Future<List<ActivityProgress>> getAllProgress() async => records;
}

class _EmptyBeceProgressRepository extends BeceProgressRepository {
  final List<BeceProgress> records;

  _EmptyBeceProgressRepository([this.records = const []]);

  @override
  Future<List<BeceProgress>> getAllProgress() async => records;
}

// Counts transcribed from the supplied document's Coverage Summary.
// Key: JHS grade / strand / sub-strand; value: [objectives, theory].
const _coverage = <String, List<int>>{
  '1/1/1': [8, 2],
  '1/1/2': [2, 0],
  '1/1/3': [0, 2],
  '1/2/1': [2, 1],
  '1/2/2': [1, 0],
  '1/2/3': [1, 2],
  '1/3/1': [5, 4],
  '1/3/2': [2, 0],
  '1/3/3': [0, 1],
  '1/3/4': [1, 0],
  '1/4/1': [2, 0],
  '1/4/2': [1, 1],
  '1/4/3': [2, 1],
  '1/4/4': [2, 0],
  '2/1/1': [6, 4],
  '2/1/3': [1, 1],
  '2/2/1': [1, 3],
  '2/2/2': [3, 1],
  '2/2/3': [3, 2],
  '2/2/4': [8, 1],
  '2/3/1': [1, 1],
  '2/3/2': [1, 1],
  '2/3/3': [1, 0],
  '2/3/4': [1, 1],
  '2/4/1': [1, 0],
  '2/4/2': [1, 2],
  '2/4/3': [2, 1],
  '2/4/4': [1, 1],
  '3/1/1': [0, 1],
  '3/1/3': [1, 0],
  '3/2/1': [1, 0],
  '3/2/2': [2, 1],
  '3/2/3': [1, 0],
  '3/2/4': [3, 1],
  '3/3/1': [0, 2],
  '3/3/2': [2, 1],
  '3/3/3': [2, 0],
  '3/3/4': [4, 2],
  '3/4/1': [2, 1],
  '3/4/2': [2, 1],
  '3/4/3': [0, 1],
  '3/4/4': [0, 1],
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('all 80 objectives retain their source paper question and answer key', () {
    const answerKeys = {
      2024:
          'A B B A D B C A B C B B B D A D D A B D D B A B A D D C D B B D A C B A A C C B',
      2025:
          'D D D C B A C C A A D D D D B C D D A D A A C D B C D C B B D D C A D A D A D A',
    };
    final actual = <int, Map<int, String>>{2024: {}, 2025: {}};
    final reference = RegExp(r'BECE (202[45]), Paper 1, Q(\d+)');
    for (final entry in beceQuizData.entries) {
      if (!entry.key.startsWith('Computing ')) continue;
      expect(entry.value.audioPath, isEmpty);
      for (final question in entry.value.questions) {
        expect(question.options, hasLength(4));
        expect(question.correctIndex, inInclusiveRange(0, 3));
        final match = reference.firstMatch(question.question)!;
        final year = int.parse(match[1]!);
        final number = int.parse(match[2]!);
        expect(
          actual[year]!.containsKey(number),
          isFalse,
          reason: 'Duplicate $year Q$number',
        );
        actual[year]![number] = 'ABCD'[question.correctIndex];
      }
    }
    for (final year in actual.keys) {
      expect(actual[year]!.keys.toSet(), {for (var i = 1; i <= 40; i++) i});
      expect(
        [for (var i = 1; i <= 40; i++) actual[year]![i]].join(),
        answerKeys[year]!.replaceAll(' ', ''),
      );
    }
  });

  test('source notes and all five embedded diagrams are retained', () {
    final questions = beceQuizData.entries
        .where((entry) => entry.key.startsWith('Computing '))
        .expand((entry) => entry.value.questions);
    final notes = questions.where((q) => q.explanation.isNotEmpty).toList();
    expect(notes, hasLength(80));
    expect(
      notes.any((q) => q.explanation.contains('All four options')),
      isTrue,
    );
    expect(
      notes.any((q) => q.explanation.contains('logical reasoning')),
      isTrue,
    );

    final imagePattern = RegExp(r'!\[[^\]]*\]\((assets/[^)]+)\)');
    final images = <String>{};
    for (final entry in becePracticeData.entries) {
      if (!entry.key.startsWith('Computing ')) continue;
      expect(entry.value.audioPath, isEmpty);
      for (final q in entry.value.questions) {
        expect(q.scenario, contains('NaCCA indicator'));
        expect(q.answer, isNotEmpty);
        for (final match in imagePattern.allMatches(
          '${q.scenario}\n${q.answer}',
        )) {
          final path = match[1]!;
          images.add(path);
          expect(File(path).existsSync(), isTrue, reason: path);
        }
      }
    }
    expect(images, hasLength(5));
  });

  test(
    'the sidebar exposes every source group in the correct Computing grade',
    () async {
      Get.put<ProgressRepository>(_EmptyProgressRepository());
      Get.put<BeceProgressRepository>(_EmptyBeceProgressRepository());
      final controller = SidebarController();
      try {
        for (var grade = 1; grade <= 3; grade++) {
          controller.selectedGrade.value = 'JHS $grade';
          await controller.refreshCourses();
          final computing = controller.courses.singleWhere(
            (c) => c.title == 'COMPUTING',
          );
          final bece = computing.strands.singleWhere((s) => s.title == 'BECE');
          expect(bece.subStrands, hasLength(4));
          final seen = <String>{};
          for (final strand in bece.subStrands) {
            final strandNumber = int.parse(strand.title.split(' ').last);
            for (final lesson in strand.lessons) {
              final subStrand = int.parse(lesson.title.split(' ').last);
              final location = '$grade/$strandNumber/$subStrand';
              seen.add(location);
              expect(
                [
                  lesson.quiz.questions.length,
                  lesson.practice.questions.length,
                ],
                _coverage[location],
                reason: location,
              );
              final key =
                  'Computing JHS$grade s$strandNumber ss$subStrand - ${lesson.topic}';
              if (lesson.quiz.questions.isNotEmpty) {
                expect(lesson.quiz, same(beceQuizData[key]), reason: key);
              }
              if (lesson.practice.questions.isNotEmpty) {
                expect(
                  lesson.practice,
                  same(becePracticeData[key]),
                  reason: key,
                );
              }
            }
          }
          expect(
            seen,
            _coverage.keys.where((k) => k.startsWith('$grade/')).toSet(),
          );
          // The existing subject retains its own BECE content.
          final english = controller.courses.singleWhere(
            (c) => c.title == 'English',
          );
          expect(
            english.strands.singleWhere((s) => s.title == 'BECE').subStrands,
            isNotEmpty,
          );
        }
      } finally {
        controller.onClose();
        Get.reset();
      }
    },
  );

  test('normal Computing completions cannot complete BECE cards', () async {
    final oldDate = DateTime(2026, 10, 12, 10, 32);
    Get.put<ProgressRepository>(
      _EmptyProgressRepository([
        for (var grade = 1; grade <= 3; grade++)
          for (final activity in ['quiz', 'guided_practice'])
            ActivityProgress(
              lessonId: 'Components of Computers and Computer Systems',
              courseName: 'COMPUTING',
              strandName: 'Strand 1',
              subStrandName: 'Components of Computers and Computer Systems',
              gradeName: 'JHS $grade',
              activityType: activity,
              subActivity: 'completion',
              isCompleted: true,
              score: 8,
              totalQuestions: 8,
              lastUpdated: oldDate,
            ),
      ]),
    );
    Get.put<BeceProgressRepository>(_EmptyBeceProgressRepository());
    final controller = SidebarController();
    try {
      for (var grade = 1; grade <= 3; grade++) {
        controller.selectedGrade.value = 'JHS $grade';
        await controller.refreshCourses();
        final computing = controller.courses.singleWhere(
          (course) => course.title == 'COMPUTING',
        );
        final bece = computing.strands.singleWhere(
          (strand) => strand.title == 'BECE',
        );
        for (final lesson in bece.subStrands.expand((s) => s.lessons)) {
          expect(lesson.quizDoneDate, isNull);
          expect(lesson.practiceDoneDate, isNull);
          expect(lesson.isCompleted, isFalse);
        }
      }
    } finally {
      controller.onClose();
      Get.reset();
    }
  });

  test(
    'an incomplete BECE record with a date cannot show as completed',
    () async {
      Get.put<ProgressRepository>(_EmptyProgressRepository());
      Get.put<BeceProgressRepository>(
        _EmptyBeceProgressRepository([
          BeceProgress(
            courseName: 'COMPUTING',
            strandName: 'Strand 1',
            subStrandName: 'Components of Computers and Computer Systems',
            gradeName: 'JHS 1',
            activityType: 'objectives',
            totalQuestions: 8,
            lastQuestionIndex: 0,
            doneDate: DateTime(2026, 10, 12),
          ),
        ]),
      );
      final controller = SidebarController();
      try {
        await controller.refreshCourses();
        final computing = controller.courses.singleWhere(
          (course) => course.title == 'COMPUTING',
        );
        final lesson = computing.strands
            .singleWhere((strand) => strand.title == 'BECE')
            .subStrands
            .first
            .lessons
            .first;
        expect(lesson.quizDoneDate, isNull);
        expect(lesson.quizScore, isNull);
        expect(lesson.isCompleted, isFalse);
      } finally {
        controller.onClose();
        Get.reset();
      }
    },
  );

  test(
    'existing BECE records match by topic without a content version',
    () async {
      Get.put<ProgressRepository>(_EmptyProgressRepository());
      Get.put<BeceProgressRepository>(
        _EmptyBeceProgressRepository([
          // This record has an older question count. The existing controller
          // still accepts it when its subject/grade/strand/topic match.
          BeceProgress(
            courseName: 'COMPUTING',
            strandName: 'Strand 1',
            subStrandName: 'Components of Computers and Computer Systems',
            gradeName: 'JHS 2',
            activityType: 'objectives',
            firstAttemptScore: 1,
            lastAttemptScore: 1,
            totalQuestions: 1,
            lastQuestionIndex: 1,
            doneDate: DateTime(2026, 10, 12),
          ),
        ]),
      );
      final controller = SidebarController();
      try {
        controller.selectedGrade.value = 'JHS 2';
        await controller.refreshCourses();
        final computing = controller.courses.singleWhere(
          (course) => course.title == 'COMPUTING',
        );
        final lesson = computing.strands
            .singleWhere((strand) => strand.title == 'BECE')
            .subStrands
            .first
            .lessons
            .first;
        expect(lesson.quiz.questions, hasLength(6));
        expect(lesson.quizDoneDate, startsWith('12 October, 2026'));
        expect(lesson.quizScore, '100%');
        expect(lesson.practiceDoneDate, isNull);
      } finally {
        controller.onClose();
        Get.reset();
      }
    },
  );

  testWidgets('Computing identifiers and pseudocode stay literal', (
    tester,
  ) async {
    const text =
        'IF (day_of_birth = "Monday" AND gender = "female") THEN\n'
        '   name = "Adwoa"\nEND IF';
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: BeceDocumentText(text: text, style: TextStyle(fontSize: 20)),
        ),
      ),
    );
    expect(find.text(text), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('original answer diagrams render in order at a narrow width', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: SizedBox(
              width: 280,
              child: BeceDocumentText(
                text:
                    '(i) Star topology\n\n'
                    '![star topology](assets/images/Computing/bece/star_topology.png)'
                    '\n\n(ii) Bus topology\n\n'
                    '![bus topology](assets/images/Computing/bece/bus_topology.png)',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(Image), findsNWidgets(2));
    expect(
      tester.getTopLeft(find.byType(Image).first).dy,
      lessThan(tester.getTopLeft(find.byType(Image).last).dy),
    );
    expect(tester.takeException(), isNull);
  });
}
