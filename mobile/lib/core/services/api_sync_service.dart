import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/encyclopedia_models.dart';
import '../models/models.dart';
import 'database_service.dart';

class SyncResult {
  final bool success;
  final String message;
  final int syncedLessons;
  final int syncedExams;
  final int syncedExercises;
  final int syncedGlossary;
  final int syncedVideos;
  final int syncedMindMaps;

  const SyncResult({
    required this.success,
    required this.message,
    this.syncedLessons = 0,
    this.syncedExams = 0,
    this.syncedExercises = 0,
    this.syncedGlossary = 0,
    this.syncedVideos = 0,
    this.syncedMindMaps = 0,
  });
}

class ApiSyncService {
  static final ApiSyncService instance = ApiSyncService._();
  ApiSyncService._();

  Future<SyncResult> syncWithBackend(String serverUrl) async {
    try {
      final res = await http
          .get(Uri.parse('$serverUrl/api/sync'))
          .timeout(const Duration(seconds: 6));
      if (res.statusCode != 200) {
        return SyncResult(
          success: false,
          message: 'تعذر الاتصال بالخادم (رمز ${res.statusCode})',
        );
      }

      final data = jsonDecode(res.body) as Map<String, dynamic>;
      final levels = (data['levels'] as List<dynamic>? ?? [])
          .map((e) => StudyLevel.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList();
      final subjects = (data['subjects'] as List<dynamic>? ?? [])
          .map((e) => Subject.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList();
      final lessons = (data['lessons'] as List<dynamic>? ?? [])
          .map((e) => Lesson.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList();
      final exercises = (data['exercises'] as List<dynamic>? ?? [])
          .map((e) => Exercise.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList();
      final exams = (data['exams'] as List<dynamic>? ?? [])
          .map((e) => Exam.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList();
      final notifications = (data['notifications'] as List<dynamic>? ?? [])
          .map((e) => AppNotification.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList();
      final glossaryTerms = (data['glossaryTerms'] as List<dynamic>? ?? [])
          .map((e) => GlossaryTerm.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList();
      final videos = (data['videos'] as List<dynamic>? ?? [])
          .map((e) => VideoResource.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList();
      final mindMaps = (data['mindMaps'] as List<dynamic>? ?? [])
          .map((e) => MindMapResource.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList();

      await DatabaseService.instance.upsertSyncedData(
        levels: levels.isEmpty ? null : levels,
        subjects: subjects.isEmpty ? null : subjects,
        lessons: lessons,
        exercises: exercises,
        exams: exams,
        notifications: notifications,
        glossaryTerms: glossaryTerms,
        videos: videos,
        mindMaps: mindMaps,
      );

      return SyncResult(
        success: true,
        message: 'تمت مزامنة الموسوعة بنجاح مع لوحة الإدارة',
        syncedLessons: lessons.length,
        syncedExams: exams.length,
        syncedExercises: exercises.length,
        syncedGlossary: glossaryTerms.length,
        syncedVideos: videos.length,
        syncedMindMaps: mindMaps.length,
      );
    } catch (_) {
      return const SyncResult(
        success: false,
        message: 'وضع عدم الاتصال: يتم استخدام محتوى الموسوعة المحلي المحفوظ.',
      );
    }
  }
}
