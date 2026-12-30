import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/quiz_screen.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/practice_content_screen.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/controller/quiz_controller.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/controller/practice_controller.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/models/progress_model.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/models/bece_progress_model.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/repositories/progress_repository.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/repositories/bece_progress_repository.dart';
import 'package:flutter_sarpongoy_twelve/features/sidebar/controller/sidebar_controller.dart';

class _Progress extends ProgressRepository {
  @override
  Future<List<ActivityProgress>> getAllProgress() async => [];
}

class _Bece extends BeceProgressRepository {
  final records = <String, BeceProgress>{};
  String key(String c, String s, String ss, String g, String a) =>
      '$c|$s|$ss|$g|$a';
  @override
  Future<List<BeceProgress>> getAllProgress() async => records.values.toList();
  @override
  Future<int> saveProgress(BeceProgress p) async {
    records[key(
          p.courseName,
          p.strandName,
          p.subStrandName,
          p.gradeName,
          p.activityType,
        )] =
        p;
    return 1;
  }

  @override
  Future<BeceProgress?> getProgress({
    required String courseName,
    required String strandName,
    required String subStrandName,
    required String gradeName,
    required String activityType,
  }) async =>
      records[key(
        courseName,
        strandName,
        subStrandName,
        gradeName,
        activityType,
      )];
}

Future<void> settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(seconds: 2));
  await tester.pump();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final width in [375.0, 1024.0]) {
    for (final subject in [
      'ENGLISH',
      'MATH',
      'COMPUTING',
      'CREATIVE ARTS',
      'CAREER',
      'FRENCH',
    ]) {
      for (final grade
          in (subject == 'ENGLISH' || subject == 'MATH' ? [1] : [1, 2, 3])) {
        testWidgets(
          '$subject JHS$grade BECE quiz scoring, visible explanations and theory at width $width',
          (tester) async {
            tester.view.physicalSize = Size(width, 1024);
            tester.view.devicePixelRatio = 1;
            addTearDown(tester.view.resetPhysicalSize);
            addTearDown(tester.view.resetDevicePixelRatio);
            Get.testMode = true;
            addTearDown(() async {
              await tester.pumpWidget(const SizedBox.shrink());
              await tester.pump(const Duration(seconds: 2));
              Get.reset();
            });
            final progress = _Bece();
            Get.put<ProgressRepository>(_Progress());
            Get.put<BeceProgressRepository>(progress);
            final sidebar = Get.put(SidebarController());
            sidebar.selectedGrade.value = 'JHS $grade';
            await sidebar.refreshCourses();
            final course = sidebar.courses.firstWhere(
              (c) => c.title.toUpperCase().contains(subject),
            );
            final bece = course.strands.singleWhere((s) => s.title == 'BECE');
            final group = bece.subStrands.firstWhere(
              (s) => s.lessons.any((l) => l.quiz.questions.isNotEmpty),
            );
            final lesson = group.lessons.firstWhere(
              (l) => l.quiz.questions.isNotEmpty,
            );
            Widget quiz() => GetMaterialApp(
              home: QuizScreen(
                lesson: lesson,
                courseName: course.title,
                strandName: group.title,
                subStrandName: lesson.topic,
                lessonNumber: lesson.lessonNumber,
                gradeName: 'JHS $grade',
                isBece: true,
              ),
            );
            await tester.pumpWidget(quiz());
            await settle(tester);
            var c = Get.find<QuizController>();
            expect(c.showQuiz.value, isTrue);
            expect(c.currentQuestionIndex.value, 0);
            c.selectOption((c.questions.first.correctIndex + 1) % 4);
            c.nextQuestion();
            await settle(tester);
            await tester.pumpWidget(const SizedBox.shrink());
            await tester.pump();
            await Get.delete<QuizController>(force: true);
            await tester.pumpWidget(quiz());
            await settle(tester);
            c = Get.find<QuizController>();
            if (c.questions.length == 1) {
              // A completed one-question paper starts a fresh re-attempt.
              expect(c.currentQuestionIndex.value, 0);
              expect(c.userAnswers, isEmpty);
              c.selectOption((c.questions.first.correctIndex + 1) % 4);
              c.nextQuestion();
            } else {
              expect(c.currentQuestionIndex.value, 1);
              expect(c.userAnswers[0], (c.questions.first.correctIndex + 1) % 4);
            }
            while (!c.showFinalResults.value) {
              c.selectOption(
                c.questions[c.currentQuestionIndex.value].correctIndex,
              );
              c.nextQuestion();
            }
            await settle(tester);
            expect(c.correctAnswersCount.value, c.questions.length - 1);
            expect(find.text('Questions and Responses'), findsOneWidget);
            expect(
              find.text(c.questions.first.explanation, findRichText: true),
              findsOneWidget,
            );
            expect(
              progress.records.values
                  .singleWhere((p) => p.activityType == 'objectives')
                  .lastQuestionIndex,
              c.questions.length,
            );
            expect(tester.takeException(), isNull);
            await tester.pumpWidget(const SizedBox.shrink());
            await tester.pump();
            await Get.delete<QuizController>(force: true);
            final theoryGroup = bece.subStrands.firstWhere(
              (s) => s.lessons.any((l) => l.practice.questions.isNotEmpty),
            );
            final theory = theoryGroup.lessons.firstWhere(
              (l) => l.practice.questions.isNotEmpty,
            );
            await tester.pumpWidget(
              GetMaterialApp(
                home: PracticeContentScreen(
                  lesson: theory,
                  courseName: course.title,
                  strandName: theoryGroup.title,
                  subStrandName: theory.topic,
                  lessonNumber: theory.lessonNumber,
                  gradeName: 'JHS $grade',
                  isBece: true,
                ),
              ),
            );
            await settle(tester);
            final practice = Get.find<PracticeController>();
            expect(practice.showScenario.value, isTrue);
            practice.revealAnswer();
            await settle(tester);
            expect(practice.showAnswer.value, isTrue);
            expect(tester.takeException(), isNull);
            await tester.pumpWidget(const SizedBox.shrink());
            await tester.pump(const Duration(seconds: 2));
            await Get.delete<PracticeController>(force: true);
            Get.reset();
          },
        );
      }
    }
  }
  for (final width in [320.0, 375.0, 1024.0]) {
    testWidgets('long French BECE results remain readable at width $width', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 1024);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(seconds: 2));
        Get.reset();
      });
      Get.testMode = true;
      Get.put<ProgressRepository>(_Progress());
      Get.put<BeceProgressRepository>(_Bece());
      final sidebar = Get.put(SidebarController());
      await sidebar.refreshCourses();
      final course = sidebar.courses.singleWhere((c) => c.title == 'FRENCH');
      final lessons =
          course.strands
              .singleWhere((s) => s.title == 'BECE')
              .subStrands
              .expand((s) => s.lessons)
              .toList()
            ..sort(
              (a, b) =>
                  b.quiz.questions.length.compareTo(a.quiz.questions.length),
            );
      final lesson = lessons.first;
      expect(lesson.quiz.questions.length, greaterThan(100));
      await tester.pumpWidget(
        GetMaterialApp(
          home: QuizScreen(
            lesson: lesson,
            courseName: 'FRENCH',
            strandName: 'Strand 2',
            subStrandName: lesson.topic,
            gradeName: 'JHS 1',
            isBece: true,
          ),
        ),
      );
      await settle(tester);
      final c = Get.find<QuizController>();
      c.correctAnswersCount.value = c.questions.length;
      c.showFinalResults.value = true;
      await settle(tester);
      expect(find.text('Questions and Responses'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
