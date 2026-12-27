import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/data/all_get_ready_data.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/data/all_learn_data.dart';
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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final report =
      jsonDecode(
            File(
              'docs/creative_arts_image_replacement.json',
            ).readAsStringSync(),
          )
          as Map<String, dynamic>;
  final images = (report['images'] as List).cast<Map<String, dynamic>>();

  test(
    'all 33 source images are bound to the intended live lesson and part',
    () async {
      expect(images, hasLength(33));
      Get.put<ProgressRepository>(_Progress());
      Get.put<BeceProgressRepository>(_BeceProgress());
      final controller = SidebarController();
      var verified = 0;
      try {
        for (var grade = 1; grade <= 3; grade++) {
          controller.selectedGrade.value = 'JHS $grade';
          await controller.refreshCourses();
          final course = controller.courses.singleWhere(
            (c) => c.title == 'CREATIVE ARTS',
          );
          for (final image in images.where((e) => e['grade'] == grade)) {
            final strand = course.strands.singleWhere(
              (s) => s.title == 'Strand ${image['strand']}',
            );
            final subStrand = strand.subStrands.singleWhere(
              (s) => s.title == 'Sub-Strand ${image['sub_strand']}',
            );
            final lesson = subStrand.lessons.singleWhere(
              (l) => l.title == 'Lesson ${image['lesson']}',
            );
            final String path;
            switch (image['role']) {
              case 'overview':
                path = lesson.getReady.overviewImagePath;
              case 'hook':
                path = lesson.getReady.hookImagePath;
              case 'teach_a':
                path = lesson.learn.parts[0].imagePath;
              case 'teach_b':
                path = lesson.learn.parts[1].imagePath;
              case 'teach_c':
                path = lesson.learn.parts[2].imagePath;
              default:
                throw StateError(
                  'Unexpected source image role: ${image['role']}',
                );
            }
            expect(
              path,
              image['destination'],
              reason: image['source_filename'] as String,
            );
            verified++;
          }
        }
        expect(verified, 33);
      } finally {
        controller.onClose();
        Get.reset();
      }
    },
  );

  test('JHS2 S2 SS1 L2 keeps Hook and Teach Part A images separate', () {
    expect(
      creativeArtsJhs2S2Ss1Lesson2GetReadyData.hookImagePath,
      'assets/images/CreativeArts/JHS2_s2_ss1_L2/H.jpg',
    );
    expect(
      creativeArtsJhs2S2Ss1Lesson2LearnData.parts.first.imagePath,
      'assets/images/CreativeArts/JHS2_s2_ss1_L2/P1.jpg',
    );
    expect(
      creativeArtsJhs2S2Ss1Lesson2LearnData.parts.first.audioPath,
      'assets/audio/CreativeArts/JHS2_s2_ss1_L2/3. Teach Part A.mp3',
    );
  });

  test(
    'all 33 replacements load from the Flutter asset bundle and decode at source dimensions',
    () async {
      for (final image in images) {
        final data = await rootBundle.load(image['destination'] as String);
        expect(
          data.lengthInBytes,
          image['source_bytes'],
          reason: image['source_filename'] as String,
        );
        final bytes = data.buffer.asUint8List(
          data.offsetInBytes,
          data.lengthInBytes,
        );
        final codec = await ui.instantiateImageCodec(bytes);
        try {
          final frame = await codec.getNextFrame();
          try {
            expect(frame.image.width, image['width']);
            expect(frame.image.height, image['height']);
          } finally {
            frame.image.dispose();
          }
        } finally {
          codec.dispose();
        }
      }
    },
  );
}
