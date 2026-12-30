import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/data/bece_quiz_data.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/data/bece_practice_data.dart';
import 'package:flutter_sarpongoy_twelve/features/sidebar/controller/sidebar_controller.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/models/progress_model.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/models/bece_progress_model.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/repositories/progress_repository.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/repositories/bece_progress_repository.dart';

class _Progress extends ProgressRepository {
  @override
  Future<List<ActivityProgress>> getAllProgress() async => [];
}

class _Bece extends BeceProgressRepository {
  @override
  Future<List<BeceProgress>> getAllProgress() async => [];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final source =
      jsonDecode(
            File('test/fixtures/french_bece_source.json').readAsStringSync(),
          )
          as Map<String, dynamic>;
  final records = (source['records'] as List).cast<Map<String, dynamic>>();
  test(
    'all French BECE source questions, answers and explanations survive import',
    () {
      expect(records, hasLength(42));
      var count = 0;
      var theories = 0;
      for (final r in records) {
        final key = r['key'] as String;
        final actual = beceQuizData[key]!.questions;
        final expected = r['objectives'] as List;
        expect(actual, hasLength(expected.length), reason: key);
        for (var i = 0; i < expected.length; i++) {
          final q = actual[i];
          final e = expected[i];
          expect(
            [q.question, q.options, q.correctIndex, q.explanation],
            [e['question'], e['options'], e['correctIndex'], e['explanation']],
            reason: '$key question ${i + 1}',
          );
          expect(q.options, hasLength(4));
          expect(q.explanation.trim(), isNotEmpty);
          expect(q.correctIndex, inInclusiveRange(0, 3));
        }
        final practice = becePracticeData[key]!.questions;
        final expectedTheory = r['theory'] as List;
        expect(practice, hasLength(expectedTheory.length));
        for (var i = 0; i < practice.length; i++) {
          expect(
            [practice[i].scenario, practice[i].answer],
            [expectedTheory[i]['scenario'], expectedTheory[i]['answer']],
          );
          expect(practice[i].scenario, isNot(contains('\n\nAnswer:\n')));
        }
        count += actual.length;
        theories += practice.length;
      }
      expect(count, 1515);
      expect(theories, 320);
      for (final raw in source['passage_contexts'] as List) {
        final nums = RegExp(r'\d+')
            .allMatches(raw['group'] as String)
            .map((m) => int.parse(m[0]!))
            .toList();
        final group = records.singleWhere(
          (r) =>
              r['grade'] == nums[0] &&
              r['strand'] == nums[1] &&
              r['substrand'] == nums[2],
        );
        final range = (raw['bounds'] as List).cast<int>();
        for (var n = range[0]; n <= range[1]; n++) {
          expect(
            beceQuizData[group['key']]!.questions[n - 1].question,
            contains(raw['text']),
          );
        }
      }
    },
  );

  test(
    'French BECE uses Word-index strand identities in all three grades',
    () async {
      Get.put<ProgressRepository>(_Progress());
      Get.put<BeceProgressRepository>(_Bece());
      final controller = SidebarController();
      try {
        for (final grade in [1, 2, 3]) {
          controller.selectedGrade.value = 'JHS $grade';
          await controller.refreshCourses();
          final french = controller.courses.singleWhere(
            (c) => c.title == 'FRENCH',
          );
          final bece = french.strands.singleWhere((s) => s.title == 'BECE');
          var visible = 0;
          for (final r in records.where((r) => r['grade'] == grade)) {
            if ((r['objectives'] as List).isEmpty &&
                (r['theory'] as List).isEmpty) {
              continue;
            }
            final strand = bece.subStrands.singleWhere(
              (s) => s.title == 'Strand ${r['strand']}',
            );
            final lesson = strand.lessons.singleWhere(
              (l) => l.title == 'Sub-strand ${r['substrand']}',
            );
            expect(identical(lesson.quiz, beceQuizData[r['key']]), isTrue);
            expect(
              identical(lesson.practice, becePracticeData[r['key']]),
              isTrue,
            );
            expect(lesson.topic, r['substrand_title']);
            expect(lesson.isCompleted, isFalse);
            visible++;
          }
          expect(
            bece.subStrands.fold<int>(0, (n, s) => n + s.lessons.length),
            visible,
          );
        }
      } finally {
        controller.onClose();
        Get.reset();
      }
    },
  );
}
