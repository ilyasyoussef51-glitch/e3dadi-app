import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/models.dart';
import 'database_service.dart';

class SyncResult {
  final bool success;
  final String message;
  final int syncedLessons;
  final int syncedExams;
  final int syncedExercises;

  const SyncResult({
    required this.success,
    required this.message,
    this.syncedLessons = 0,
    this.syncedExams = 0,
    this.syncedExercises = 0,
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

      await DatabaseService.instance.upsertSyncedData(
        lessons: lessons,
        exercises: exercises,
        exams: exams,
        notifications: notifications,
      );

      return SyncResult(
        success: true,
        message: 'تمت المزامنة بنجاح مع لوحة الإدارة',
        syncedLessons: lessons.length,
        syncedExams: exams.length,
        syncedExercises: exercises.length,
      );
    } catch (e) {
      return const SyncResult(
        success: false,
        message: 'وضع عدم الاتصال: يتم استخدام المحتوى المحلي المحفوظ.',
      );
    }
  }
}
