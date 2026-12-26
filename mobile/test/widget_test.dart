import 'package:flutter_test/flutter_test.dart';
import 'package:e3dadi/core/data/moroccan_curriculum_seed.dart';
import 'package:e3dadi/core/data/seed_encyclopedia.dart';
import 'package:e3dadi/core/models/encyclopedia_models.dart';
import 'package:e3dadi/core/models/models.dart';
import 'package:e3dadi/core/services/ai_tutor_service.dart';

void main() {
  group('Moroccan Curriculum Seed Tests', () {
    test('Contains all 3 middle school levels (1AC, 2AC, 3AC)', () {
      expect(MoroccanCurriculumSeed.levels.length, 3);
      expect(
        MoroccanCurriculumSeed.levels.map((l) => l.id).toList(),
        ['1ac', '2ac', '3ac'],
      );
    });

    test('Contains 10 subjects for each level (30 total)', () {
      expect(MoroccanCurriculumSeed.subjects.length, 30);
      expect(
        MoroccanCurriculumSeed.subjects.where((s) => s.levelId == '3ac').length,
        10,
      );
    });

    test('Lessons serialize and deserialize cleanly', () {
      final first = MoroccanCurriculumSeed.lessons.first;
      final map = first.toMap();
      final restored = Lesson.fromMap(map);
      expect(restored.id, first.id);
      expect(restored.title, first.title);
      expect(restored.rules.length, first.rules.length);
    });

    test('Exams include local and regional unified exams for 3AC', () {
      final categories = MoroccanCurriculumSeed.exams.map((e) => e.category).toSet();
      expect(categories.contains('local_unified'), isTrue);
      expect(categories.contains('regional_unified'), isTrue);
      expect(categories.contains('fard_1'), isTrue);
    });
  });

  group('Encyclopedia Tests (Glossary, Videos, Mind Maps)', () {
    test('Glossary terms serialize cleanly', () {
      final g = seedGlossaryTerms.first;
      final restored = GlossaryTerm.fromMap(g.toMap());
      expect(restored.termAr, g.termAr);
      expect(restored.termFr, g.termFr);
      expect(restored.termEn, g.termEn);
    });

    test('Mind maps serialize and deserialize cleanly', () {
      final m = seedMindMaps.first;
      final restored = MindMapResource.fromMap(m.toMap());
      expect(restored.id, m.id);
      expect(restored.branches.length, m.branches.length);
    });

    test('Official video references are populated', () {
      expect(seedVideoResources.isNotEmpty, isTrue);
      expect(seedVideoResources.every((v) => v.isOfficial), isTrue);
    });
  });

  group('Smart AI Tutor (الأستاذ الذكي) Tests', () {
    test('Solves linear equation step-by-step in Arabic', () async {
      final reply = await AiTutorService.instance.askTutor(
        prompt: '2x + 4 = 10',
        levelId: '3ac',
        language: 'ar',
        availableLessons: MoroccanCurriculumSeed.lessons,
      );
      expect(reply.contains('خطوة بخطوة'), isTrue);
      expect(reply.contains('3'), isTrue);
    });

    test('Solves linear equation step-by-step in French', () async {
      final reply = await AiTutorService.instance.askTutor(
        prompt: '3x - 6 = 0',
        levelId: '3ac',
        language: 'fr',
        availableLessons: MoroccanCurriculumSeed.lessons,
      );
      expect(reply.contains('étape par étape'), isTrue);
      expect(reply.contains('2'), isTrue);
    });
  });
}
