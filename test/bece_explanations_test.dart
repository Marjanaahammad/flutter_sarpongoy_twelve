import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_sarpongoy_twelve/features/home/screens/contents/data/bece_quiz_data.dart';

void main() {
  test(
    'all 280 added explanations preserve question identity, answer and source notes',
    () {
      final data = jsonDecode(
        File('docs/bece_objective_explanations.json').readAsStringSync(),
      );
      final rows = (data['records'] as List).cast<Map<String, dynamic>>();
      expect(rows, hasLength(280));
      for (final r in rows) {
        final q = beceQuizData[r['key']]!.questions[r['index'] as int];
        expect(q.question, r['question']);
        expect(q.options, r['options']);
        expect(q.correctIndex, r['correctIndex']);
        expect(q.options[q.correctIndex], r['correct_option']);
        expect(q.explanation, r['explanation']);
        expect(q.explanation.trim(), isNotEmpty);
        if ((r['original_explanation'] as String).isNotEmpty) {
          expect(q.explanation, contains(r['original_explanation']));
        }
      }
    },
  );
}
