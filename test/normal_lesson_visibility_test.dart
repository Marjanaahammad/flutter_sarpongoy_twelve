import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/controller/learn_controller.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/widgets/learn_part_widget.dart';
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
  @override
  Future<List<BeceProgress>> getAllProgress() async => [];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final grade in [1, 2, 3]) {
    for (final subject in ['ENGLISH', 'MATH', 'FRENCH']) {
      for (final width in [375.0, 1024.0]) {
        testWidgets(
          '$subject JHS$grade actual learn image and controls at $width',
          (tester) async {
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
            sidebar.selectedGrade.value = 'JHS $grade';
            await sidebar.refreshCourses();
            final course = sidebar.courses.firstWhere(
              (c) => c.title.toUpperCase() == subject,
            );
            final lesson = course.strands
                .where((s) => s.title != 'BECE')
                .expand((s) => s.subStrands)
                .expand((s) => s.lessons)
                .firstWhere((l) => l.learn.parts.isNotEmpty);
            final controller = LearnController();
            controller.model = lesson.learn;
            controller.currentPartIndex.value = subject == 'FRENCH'
                ? controller.model.parts.length - 1
                : 0;
            addTearDown(controller.onClose);
            await tester.pumpWidget(
              MaterialApp(
                home: Scaffold(
                  body: SingleChildScrollView(
                    child: LearnPartWidget(controller: controller),
                  ),
                ),
              ),
            );
            await tester.pump();
            await tester.pump(const Duration(seconds: 4));
            await tester.pump();
            if (controller.currentPart.videoPath != null) {
              expect(
                File(controller.currentPart.videoPath!).existsSync(),
                isTrue,
              );
              expect(find.byType(CircularProgressIndicator), findsOneWidget);
            } else {
              final image = find.byWidgetPredicate(
                (w) =>
                    w is Image &&
                    w.image is AssetImage &&
                    (w.image as AssetImage).assetName ==
                        controller.currentPart.imagePath,
              );
              expect(image, findsOneWidget);
              expect(tester.getSize(image).width, greaterThan(0));
            }
            expect(tester.takeException(), isNull);
          },
        );
      }
    }
  }
}
