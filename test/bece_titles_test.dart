import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/models/bece_progress_model.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/models/progress_model.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/repositories/bece_progress_repository.dart';
import 'package:flutter_sarpongoy_twelve/features/progress/repositories/progress_repository.dart';
import 'package:flutter_sarpongoy_twelve/features/sidebar/controller/sidebar_controller.dart';

class _Progress extends ProgressRepository {
  @override
  Future<List<ActivityProgress>> getAllProgress() async => [];
}

class _BeceProgress extends BeceProgressRepository {
  @override
  Future<List<BeceProgress>> getAllProgress() async => [];
}

String _heading(String title) =>
    title.trim().replaceAll(RegExp(r'\s+'), ' ').toLowerCase();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final fixture =
      jsonDecode(
            File('test/fixtures/bece_source_titles.json').readAsStringSync(),
          )
          as Map<String, dynamic>;
  final expected = (fixture['titles'] as List).cast<Map<String, dynamic>>();

  setUp(() {
    Get.put<ProgressRepository>(_Progress());
    Get.put<BeceProgressRepository>(_BeceProgress());
  });
  tearDown(Get.reset);

  test(
    'all 105 source strand and sub-strand titles appear at the correct level',
    () async {
      final controller = SidebarController();
      var verified = 0;
      try {
        for (var grade = 1; grade <= 3; grade++) {
          controller.selectedGrade.value = 'JHS $grade';
          await controller.refreshCourses();
          for (final entry in expected.where((e) => e['grade'] == grade)) {
            final course = controller.courses.singleWhere(
              (c) => c.title == entry['course'],
            );
            final parent = course.strands
                .singleWhere((s) => s.title == 'BECE')
                .subStrands
                .singleWhere((s) => s.title == 'Strand ${entry['strand']}');
            expect(
              _heading(parent.subtitle),
              _heading(entry['strandTitle'] as String),
              reason:
                  '${entry['course']} JHS $grade Strand ${entry['strand']} must use the strand heading, not a sub-strand name',
            );
            final lesson = parent.lessons.singleWhere(
              (l) => l.title == 'Sub-strand ${entry['subStrand']}',
            );
            expect(
              lesson.topic,
              entry['subStrandTitle'],
              reason:
                  '${entry['course']} JHS $grade Strand ${entry['strand']} Sub-strand ${entry['subStrand']}',
            );
            verified++;
          }
        }
        expect(verified, 105);
      } finally {
        controller.onClose();
      }
    },
  );

  test(
    'all BECE groups preserve their curriculum parent heading in every grade',
    () async {
      final controller = SidebarController();
      final audit = <Map<String, dynamic>>[];
      try {
        for (var grade = 1; grade <= 3; grade++) {
          controller.selectedGrade.value = 'JHS $grade';
          await controller.refreshCourses();
          for (final course in controller.courses) {
            final bece = course.strands
                .where((s) => s.title == 'BECE')
                .firstOrNull;
            if (bece == null) continue;
            final groups = <Map<String, dynamic>>[];
            for (final group in bece.subStrands) {
              final normal = course.strands.singleWhere(
                (s) => s.title == group.title,
              );
              expect(group.subtitle, normal.subtitle);
              expect(group.lessons.every((l) => l.topic.isNotEmpty), isTrue);
              groups.add({
                'strand': group.title,
                'heading': group.subtitle,
                'subStrands': [
                  for (final lesson in group.lessons)
                    {'number': lesson.title, 'heading': lesson.topic},
                ],
              });
            }
            audit.add({
              'course': course.title,
              'grade': grade,
              'groups': groups,
            });
          }
        }
        // French now exposes BECE in all three grades alongside the 24 existing entries.
        expect(audit.length, 27);
        File(
          '/tmp/bece_titles_actual.json',
        ).writeAsStringSync(const JsonEncoder.withIndent('  ').convert(audit));
      } finally {
        controller.onClose();
      }
    },
  );
}
