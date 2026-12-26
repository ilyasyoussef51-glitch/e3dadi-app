import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/encyclopedia_models.dart';
import '../models/models.dart';
import '../services/api_sync_service.dart';
import '../services/database_service.dart';

class AppProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService.instance;

  bool isLoading = true;
  bool isDarkMode = false;
  bool isOfflineOnly = false;
  bool isPremium = false;

  String studentName = 'التلميذ المجتهد';
  String selectedLevelId = '3ac';
  String serverUrl = 'http://10.0.2.2:4000';
  List<String> favoriteSubjectIds = ['3ac_math', '3ac_physics'];

  int exercisesSolvedCount = 0;

  List<StudyLevel> levels = [];
  List<Subject> allSubjects = [];
  List<Lesson> allLessons = [];
  List<Exercise> allExercises = [];
  List<Exam> allExams = [];
  List<QuizAttempt> quizAttempts = [];
  List<AppNotification> notifications = [];
  List<ActivityLog> activityLogs = [];
  List<GlossaryTerm> allGlossaryTerms = [];
  List<VideoResource> allVideos = [];
  List<MindMapResource> allMindMaps = [];

  Future<void> initialize() async {
    isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    isDarkMode = prefs.getBool('is_dark_mode') ?? false;
    isOfflineOnly = prefs.getBool('is_offline_only') ?? false;
    isPremium = prefs.getBool('is_premium') ?? false;
    studentName = prefs.getString('student_name') ?? 'التلميذ المجتهد';
    selectedLevelId = prefs.getString('selected_level_id') ?? '3ac';
    serverUrl = prefs.getString('server_url') ?? 'http://10.0.2.2:4000';
    exercisesSolvedCount = prefs.getInt('exercises_solved_count') ?? 0;
    favoriteSubjectIds = prefs.getStringList('favorite_subjects') ?? ['3ac_math', '3ac_physics'];

    await reloadFromDatabase();
    isLoading = false;
    notifyListeners();
  }

  Future<void> reloadFromDatabase() async {
    levels = await _db.getLevels();
    allSubjects = await _db.getSubjects();
    allLessons = await _db.getLessons();
    allExercises = await _db.getExercises();
    allExams = await _db.getExams();
    quizAttempts = await _db.getQuizAttempts();
    notifications = await _db.getNotifications();
    activityLogs = await _db.getActivityLogs();
    allGlossaryTerms = await _db.getGlossaryTerms();
    allVideos = await _db.getVideoResources();
    allMindMaps = await _db.getMindMaps();
    notifyListeners();
  }

  List<Subject> get currentLevelSubjects =>
      allSubjects.where((s) => s.levelId == selectedLevelId).toList();

  List<Lesson> get currentLevelLessons =>
      allLessons.where((l) => l.levelId == selectedLevelId).toList();

  List<Exercise> get currentLevelExercises =>
      allExercises.where((e) => e.levelId == selectedLevelId).toList();

  List<Exam> get currentLevelExams =>
      allExams.where((e) => e.levelId == selectedLevelId).toList();

  int get unreadNotificationsCount =>
      notifications.where((n) => !n.isRead).length;

  int get completedLessonsCount =>
      allLessons.where((l) => l.isCompleted).length;

  double get overallProgressRate {
    final lvlLessons = currentLevelLessons.where((l) => !l.isComingSoon).toList();
    if (lvlLessons.isEmpty) return 0;
    final done = lvlLessons.where((l) => l.isCompleted).length;
    return (done / lvlLessons.length).clamp(0.0, 1.0);
  }

  Subject? subjectById(String id) {
    try {
      return allSubjects.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }

  StudyLevel? levelById(String id) {
    try {
      return levels.firstWhere((l) => l.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> setSelectedLevel(String levelId) async {
    selectedLevelId = levelId;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_level_id', levelId);
    await logActivity('تغيير المستوى الدراسي', levelById(levelId)?.nameAr ?? levelId);
    notifyListeners();
  }

  Future<void> toggleDarkMode() async {
    isDarkMode = !isDarkMode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_dark_mode', isDarkMode);
    notifyListeners();
  }

  Future<void> toggleOfflineOnly(bool value) async {
    isOfflineOnly = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_offline_only', value);
    notifyListeners();
  }

  Future<void> setPremium(bool value) async {
    isPremium = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_premium', value);
    await logActivity(value ? 'تفعيل باقة بريميوم' : 'إلغاء باقة بريميوم', 'إعدادي بريميوم');
    notifyListeners();
  }

  Future<void> updateStudentProfile({required String name, String? newServerUrl}) async {
    studentName = name.trim().isEmpty ? 'التلميذ المجتهد' : name.trim();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('student_name', studentName);
    if (newServerUrl != null && newServerUrl.trim().isNotEmpty) {
      serverUrl = newServerUrl.trim();
      await prefs.setString('server_url', serverUrl);
    }
    notifyListeners();
  }

  Future<void> toggleFavoriteSubject(String subjectId) async {
    if (favoriteSubjectIds.contains(subjectId)) {
      favoriteSubjectIds.remove(subjectId);
    } else {
      favoriteSubjectIds.add(subjectId);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorite_subjects', favoriteSubjectIds);
    notifyListeners();
  }

  Future<void> toggleLessonFavorite(Lesson lesson) async {
    final next = !lesson.isFavorite;
    await _db.updateLessonFlags(lesson.id, isFavorite: next);
    final idx = allLessons.indexWhere((l) => l.id == lesson.id);
    if (idx != -1) allLessons[idx] = lesson.copyWith(isFavorite: next);
    await logActivity(next ? 'إضافة للمفضلة' : 'إزالة من المفضلة', lesson.title);
    notifyListeners();
  }

  Future<void> toggleLessonCompleted(Lesson lesson) async {
    final next = !lesson.isCompleted;
    await _db.updateLessonFlags(lesson.id, isCompleted: next);
    final idx = allLessons.indexWhere((l) => l.id == lesson.id);
    if (idx != -1) allLessons[idx] = lesson.copyWith(isCompleted: next);
    if (next) {
      await logActivity('إتمام درس', lesson.title);
    }
    notifyListeners();
  }

  Future<void> markLessonDownloaded(Lesson lesson) async {
    await _db.updateLessonFlags(lesson.id, isDownloaded: true);
    final idx = allLessons.indexWhere((l) => l.id == lesson.id);
    if (idx != -1) allLessons[idx] = lesson.copyWith(isDownloaded: true);
    await logActivity('تحميل درس للعمل دون إنترنت', lesson.title);
    notifyListeners();
  }

  Future<void> markExamDownloaded(Exam exam) async {
    await _db.updateExamFlags(exam.id, isDownloaded: true);
    final idx = allExams.indexWhere((e) => e.id == exam.id);
    if (idx != -1) allExams[idx] = exam.copyWith(isDownloaded: true);
    await logActivity('تحميل امتحان PDF', exam.title);
    notifyListeners();
  }

  Future<void> incrementExamView(Exam exam) async {
    final next = exam.viewsCount + 1;
    await _db.updateExamFlags(exam.id, viewsCount: next);
    final idx = allExams.indexWhere((e) => e.id == exam.id);
    if (idx != -1) allExams[idx] = exam.copyWith(viewsCount: next);
    notifyListeners();
  }

  Future<void> recordExerciseSolved(int count) async {
    exercisesSolvedCount += count;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('exercises_solved_count', exercisesSolvedCount);
    await logActivity('إنجاز تمارين تفاعلية', '$count تمارين');
    notifyListeners();
  }

  Future<void> saveQuizAttempt(QuizAttempt attempt) async {
    await _db.insertQuizAttempt(attempt);
    quizAttempts.insert(0, attempt);
    await logActivity(
      'اجتياز اختبار (${attempt.scoreOutOf20.toStringAsFixed(1)}/20)',
      attempt.title,
    );
    notifyListeners();
  }

  Future<void> markNotificationRead(AppNotification n) async {
    await _db.markNotificationRead(n.id);
    final idx = notifications.indexWhere((item) => item.id == n.id);
    if (idx != -1) notifications[idx] = n.copyWith(isRead: true);
    notifyListeners();
  }

  Future<void> logActivity(String action, String targetTitle) async {
    final log = ActivityLog(
      id: 'act_${DateTime.now().microsecondsSinceEpoch}',
      action: action,
      targetTitle: targetTitle,
      timestamp: DateTime.now().toIso8601String().substring(0, 16).replaceFirst('T', ' '),
    );
    await _db.insertActivityLog(log);
    activityLogs.insert(0, log);
    if (activityLogs.length > 30) activityLogs.removeLast();
  }

  Future<SyncResult> syncNow() async {
    if (isOfflineOnly) {
      return const SyncResult(success: false, message: 'وضع عدم الاتصال مفعل حالياً.');
    }
    final result = await ApiSyncService.instance.syncWithBackend(serverUrl);
    if (result.success) {
      await reloadFromDatabase();
    }
    return result;
  }
}
