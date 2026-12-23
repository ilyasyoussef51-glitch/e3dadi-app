import 'dart:convert';

class StudyLevel {
  final String id; // '1ac', '2ac', '3ac'
  final String nameAr;
  final String shortName;
  final String descriptionAr;
  final int orderIndex;

  const StudyLevel({
    required this.id,
    required this.nameAr,
    required this.shortName,
    required this.descriptionAr,
    required this.orderIndex,
  });

  factory StudyLevel.fromMap(Map<String, dynamic> map) => StudyLevel(
        id: map['id'] as String,
        nameAr: map['name_ar'] as String,
        shortName: map['short_name'] as String,
        descriptionAr: map['description_ar'] as String? ?? '',
        orderIndex: map['order_index'] as int? ?? 0,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'name_ar': nameAr,
        'short_name': shortName,
        'description_ar': descriptionAr,
        'order_index': orderIndex,
      };
}

class Subject {
  final String id;
  final String levelId;
  final String nameAr;
  final String nameFr;
  final String iconName;
  final int colorHex;
  final String descriptionAr;
  final int orderIndex;

  const Subject({
    required this.id,
    required this.levelId,
    required this.nameAr,
    required this.nameFr,
    required this.iconName,
    required this.colorHex,
    required this.descriptionAr,
    required this.orderIndex,
  });

  factory Subject.fromMap(Map<String, dynamic> map) => Subject(
        id: map['id'] as String,
        levelId: map['level_id'] as String,
        nameAr: map['name_ar'] as String,
        nameFr: map['name_fr'] as String? ?? '',
        iconName: map['icon_name'] as String? ?? 'book',
        colorHex: map['color_hex'] as int? ?? 0xFF0D7377,
        descriptionAr: map['description_ar'] as String? ?? '',
        orderIndex: map['order_index'] as int? ?? 0,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'level_id': levelId,
        'name_ar': nameAr,
        'name_fr': nameFr,
        'icon_name': iconName,
        'color_hex': colorHex,
        'description_ar': descriptionAr,
        'order_index': orderIndex,
      };
}

class LessonTableData {
  final String title;
  final List<String> headers;
  final List<List<String>> rows;

  const LessonTableData({
    required this.title,
    required this.headers,
    required this.rows,
  });

  factory LessonTableData.fromJson(Map<String, dynamic> json) => LessonTableData(
        title: json['title'] as String? ?? '',
        headers: List<String>.from(json['headers'] ?? const []),
        rows: (json['rows'] as List<dynamic>? ?? const [])
            .map((r) => List<String>.from(r as List<dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        'headers': headers,
        'rows': rows,
      };
}

class ComprehensionQuestion {
  final String question;
  final String answer;

  const ComprehensionQuestion({required this.question, required this.answer});

  factory ComprehensionQuestion.fromJson(Map<String, dynamic> json) =>
      ComprehensionQuestion(
        question: json['question'] as String? ?? '',
        answer: json['answer'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'question': question,
        'answer': answer,
      };
}

class Lesson {
  final String id;
  final String levelId;
  final String subjectId;
  final int term; // 1 = الدورة الأولى, 2 = الدورة الثانية
  final String unitTitle;
  final String title;
  final String summary;
  final String explanation;
  final List<String> rules;
  final List<String> examples;
  final List<LessonTableData> tables;
  final List<ComprehensionQuestion> comprehensionQuestions;
  final List<String> keywords;
  final bool isComingSoon;
  final bool isFavorite;
  final bool isCompleted;
  final bool isDownloaded;
  final String createdAt;

  const Lesson({
    required this.id,
    required this.levelId,
    required this.subjectId,
    required this.term,
    required this.unitTitle,
    required this.title,
    required this.summary,
    required this.explanation,
    required this.rules,
    required this.examples,
    required this.tables,
    required this.comprehensionQuestions,
    required this.keywords,
    this.isComingSoon = false,
    this.isFavorite = false,
    this.isCompleted = false,
    this.isDownloaded = false,
    required this.createdAt,
  });

  Lesson copyWith({
    bool? isFavorite,
    bool? isCompleted,
    bool? isDownloaded,
  }) =>
      Lesson(
        id: id,
        levelId: levelId,
        subjectId: subjectId,
        term: term,
        unitTitle: unitTitle,
        title: title,
        summary: summary,
        explanation: explanation,
        rules: rules,
        examples: examples,
        tables: tables,
        comprehensionQuestions: comprehensionQuestions,
        keywords: keywords,
        isComingSoon: isComingSoon,
        isFavorite: isFavorite ?? this.isFavorite,
        isCompleted: isCompleted ?? this.isCompleted,
        isDownloaded: isDownloaded ?? this.isDownloaded,
        createdAt: createdAt,
      );

  factory Lesson.fromMap(Map<String, dynamic> map) {
    List<String> decodeStringList(dynamic val) {
      if (val == null || (val is String && val.isEmpty)) return [];
      if (val is List) return List<String>.from(val);
      return List<String>.from(jsonDecode(val as String) as List);
    }

    List<LessonTableData> decodeTables(dynamic val) {
      if (val == null || (val is String && val.isEmpty)) return [];
      final list = val is List ? val : jsonDecode(val as String) as List;
      return list
          .map((e) => LessonTableData.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }

    List<ComprehensionQuestion> decodeQuestions(dynamic val) {
      if (val == null || (val is String && val.isEmpty)) return [];
      final list = val is List ? val : jsonDecode(val as String) as List;
      return list
          .map((e) => ComprehensionQuestion.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }

    return Lesson(
      id: map['id'] as String,
      levelId: map['level_id'] as String,
      subjectId: map['subject_id'] as String,
      term: map['term'] as int? ?? 1,
      unitTitle: map['unit_title'] as String? ?? '',
      title: map['title'] as String,
      summary: map['summary'] as String? ?? '',
      explanation: map['explanation'] as String? ?? '',
      rules: decodeStringList(map['rules_json']),
      examples: decodeStringList(map['examples_json']),
      tables: decodeTables(map['tables_json']),
      comprehensionQuestions: decodeQuestions(map['comprehension_json']),
      keywords: decodeStringList(map['keywords_json']),
      isComingSoon: (map['is_coming_soon'] as int? ?? 0) == 1,
      isFavorite: (map['is_favorite'] as int? ?? 0) == 1,
      isCompleted: (map['is_completed'] as int? ?? 0) == 1,
      isDownloaded: (map['is_downloaded'] as int? ?? 0) == 1,
      createdAt: map['created_at'] as String? ?? '2026-09-01',
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'level_id': levelId,
        'subject_id': subjectId,
        'term': term,
        'unit_title': unitTitle,
        'title': title,
        'summary': summary,
        'explanation': explanation,
        'rules_json': jsonEncode(rules),
        'examples_json': jsonEncode(examples),
        'tables_json': jsonEncode(tables.map((t) => t.toJson()).toList()),
        'comprehension_json':
            jsonEncode(comprehensionQuestions.map((q) => q.toJson()).toList()),
        'keywords_json': jsonEncode(keywords),
        'is_coming_soon': isComingSoon ? 1 : 0,
        'is_favorite': isFavorite ? 1 : 0,
        'is_completed': isCompleted ? 1 : 0,
        'is_downloaded': isDownloaded ? 1 : 0,
        'created_at': createdAt,
      };
}

enum ExerciseType {
  qcm,
  trueFalse,
  fillBlank,
  comprehension,
  calculation,
  application,
}

extension ExerciseTypeExt on ExerciseType {
  String get code {
    switch (this) {
      case ExerciseType.qcm:
        return 'qcm';
      case ExerciseType.trueFalse:
        return 'true_false';
      case ExerciseType.fillBlank:
        return 'fill_blank';
      case ExerciseType.comprehension:
        return 'comprehension';
      case ExerciseType.calculation:
        return 'calculation';
      case ExerciseType.application:
        return 'application';
    }
  }

  String get labelAr {
    switch (this) {
      case ExerciseType.qcm:
        return 'اختيار من متعدد';
      case ExerciseType.trueFalse:
        return 'صح أو خطأ';
      case ExerciseType.fillBlank:
        return 'أكمل الفراغ';
      case ExerciseType.comprehension:
        return 'الفهم والتحليل';
      case ExerciseType.calculation:
        return 'تمارين الحساب';
      case ExerciseType.application:
        return 'تمارين التطبيق';
    }
  }

  static ExerciseType fromCode(String code) {
    switch (code) {
      case 'true_false':
        return ExerciseType.trueFalse;
      case 'fill_blank':
        return ExerciseType.fillBlank;
      case 'comprehension':
        return ExerciseType.comprehension;
      case 'calculation':
        return ExerciseType.calculation;
      case 'application':
        return ExerciseType.application;
      default:
        return ExerciseType.qcm;
    }
  }
}

class Exercise {
  final String id;
  final String levelId;
  final String subjectId;
  final String lessonId;
  final ExerciseType type;
  final String difficulty; // 'easy', 'medium', 'hard'
  final String question;
  final List<String> options;
  final String correctAnswer;
  final String explanation;
  final int points;

  const Exercise({
    required this.id,
    required this.levelId,
    required this.subjectId,
    required this.lessonId,
    required this.type,
    required this.difficulty,
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
    this.points = 2,
  });

  String get difficultyAr {
    switch (difficulty) {
      case 'easy':
        return 'سهل';
      case 'hard':
        return 'متقدم';
      default:
        return 'متوسط';
    }
  }

  factory Exercise.fromMap(Map<String, dynamic> map) => Exercise(
        id: map['id'] as String,
        levelId: map['level_id'] as String,
        subjectId: map['subject_id'] as String,
        lessonId: map['lesson_id'] as String? ?? '',
        type: ExerciseTypeExt.fromCode(map['type'] as String? ?? 'qcm'),
        difficulty: map['difficulty'] as String? ?? 'medium',
        question: map['question'] as String,
        options: List<String>.from(
            jsonDecode(map['options_json'] as String? ?? '[]') as List),
        correctAnswer: map['correct_answer'] as String,
        explanation: map['explanation'] as String? ?? '',
        points: map['points'] as int? ?? 2,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'level_id': levelId,
        'subject_id': subjectId,
        'lesson_id': lessonId,
        'type': type.code,
        'difficulty': difficulty,
        'question': question,
        'options_json': jsonEncode(options),
        'correct_answer': correctAnswer,
        'explanation': explanation,
        'points': points,
      };
}

class ExamQuestion {
  final String prompt;
  final double points;
  final List<String> options; // empty if open question
  final String modelAnswer;

  const ExamQuestion({
    required this.prompt,
    required this.points,
    this.options = const [],
    required this.modelAnswer,
  });

  factory ExamQuestion.fromJson(Map<String, dynamic> json) => ExamQuestion(
        prompt: json['prompt'] as String? ?? '',
        points: (json['points'] as num? ?? 2).toDouble(),
        options: List<String>.from(json['options'] ?? const []),
        modelAnswer: json['modelAnswer'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'prompt': prompt,
        'points': points,
        'options': options,
        'modelAnswer': modelAnswer,
      };
}

class Exam {
  final String id;
  final String levelId;
  final String subjectId;
  final String category; // fard_1, fard_2, homework, term_1, term_2, past, mock, local_unified, regional_unified
  final int term;
  final String academicYear;
  final int durationMinutes;
  final String title;
  final List<ExamQuestion> questions;
  final String gradingScale;
  final String modelCorrection;
  final int viewsCount;
  final bool isDownloaded;

  const Exam({
    required this.id,
    required this.levelId,
    required this.subjectId,
    required this.category,
    required this.term,
    required this.academicYear,
    required this.durationMinutes,
    required this.title,
    required this.questions,
    required this.gradingScale,
    required this.modelCorrection,
    this.viewsCount = 0,
    this.isDownloaded = false,
  });

  String get categoryAr {
    switch (category) {
      case 'fard_1':
        return 'فروض المرحلة الأولى';
      case 'fard_2':
        return 'فروض المرحلة الثانية';
      case 'homework':
        return 'الفروض المنزلية';
      case 'term_1':
        return 'امتحانات الدورة الأولى';
      case 'term_2':
        return 'امتحانات الدورة الثانية';
      case 'past':
        return 'امتحانات السنوات السابقة';
      case 'mock':
        return 'امتحانات تجريبية';
      case 'local_unified':
        return 'الامتحان الموحد المحلي';
      case 'regional_unified':
        return 'الامتحان الموحد الجهوي/الإقليمي';
      default:
        return 'امتحان';
    }
  }

  Exam copyWith({bool? isDownloaded, int? viewsCount}) => Exam(
        id: id,
        levelId: levelId,
        subjectId: subjectId,
        category: category,
        term: term,
        academicYear: academicYear,
        durationMinutes: durationMinutes,
        title: title,
        questions: questions,
        gradingScale: gradingScale,
        modelCorrection: modelCorrection,
        viewsCount: viewsCount ?? this.viewsCount,
        isDownloaded: isDownloaded ?? this.isDownloaded,
      );

  factory Exam.fromMap(Map<String, dynamic> map) {
    final qList = jsonDecode(map['questions_json'] as String? ?? '[]') as List;
    return Exam(
      id: map['id'] as String,
      levelId: map['level_id'] as String,
      subjectId: map['subject_id'] as String,
      category: map['category'] as String,
      term: map['term'] as int? ?? 1,
      academicYear: map['academic_year'] as String? ?? '2025-2026',
      durationMinutes: map['duration_minutes'] as int? ?? 60,
      title: map['title'] as String,
      questions: qList
          .map((e) => ExamQuestion.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      gradingScale: map['grading_scale'] as String? ?? '',
      modelCorrection: map['model_correction'] as String? ?? '',
      viewsCount: map['views_count'] as int? ?? 0,
      isDownloaded: (map['is_downloaded'] as int? ?? 0) == 1,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'level_id': levelId,
        'subject_id': subjectId,
        'category': category,
        'term': term,
        'academic_year': academicYear,
        'duration_minutes': durationMinutes,
        'title': title,
        'questions_json':
            jsonEncode(questions.map((q) => q.toJson()).toList()),
        'grading_scale': gradingScale,
        'model_correction': modelCorrection,
        'views_count': viewsCount,
        'is_downloaded': isDownloaded ? 1 : 0,
      };
}

class QuizAttempt {
  final String id;
  final String title;
  final String levelId;
  final String subjectId;
  final double scoreOutOf20;
  final int totalQuestions;
  final int correctCount;
  final int durationSeconds;
  final String createdAt;

  const QuizAttempt({
    required this.id,
    required this.title,
    required this.levelId,
    required this.subjectId,
    required this.scoreOutOf20,
    required this.totalQuestions,
    required this.correctCount,
    required this.durationSeconds,
    required this.createdAt,
  });

  factory QuizAttempt.fromMap(Map<String, dynamic> map) => QuizAttempt(
        id: map['id'] as String,
        title: map['title'] as String,
        levelId: map['level_id'] as String,
        subjectId: map['subject_id'] as String,
        scoreOutOf20: (map['score_out_of_20'] as num).toDouble(),
        totalQuestions: map['total_questions'] as int,
        correctCount: map['correct_count'] as int,
        durationSeconds: map['duration_seconds'] as int,
        createdAt: map['created_at'] as String,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'level_id': levelId,
        'subject_id': subjectId,
        'score_out_of_20': scoreOutOf20,
        'total_questions': totalQuestions,
        'correct_count': correctCount,
        'duration_seconds': durationSeconds,
        'created_at': createdAt,
      };
}

class AppNotification {
  final String id;
  final String title;
  final String body;
  final String type; // lesson, exam, correction, exercise, reminder
  final bool isRead;
  final String createdAt;

  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    this.isRead = false,
    required this.createdAt,
  });

  AppNotification copyWith({bool? isRead}) => AppNotification(
        id: id,
        title: title,
        body: body,
        type: type,
        isRead: isRead ?? this.isRead,
        createdAt: createdAt,
      );

  factory AppNotification.fromMap(Map<String, dynamic> map) => AppNotification(
        id: map['id'] as String,
        title: map['title'] as String,
        body: map['body'] as String,
        type: map['type'] as String? ?? 'reminder',
        isRead: (map['is_read'] as int? ?? 0) == 1,
        createdAt: map['created_at'] as String,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'body': body,
        'type': type,
        'is_read': isRead ? 1 : 0,
        'created_at': createdAt,
      };
}

class ActivityLog {
  final String id;
  final String action;
  final String targetTitle;
  final String timestamp;

  const ActivityLog({
    required this.id,
    required this.action,
    required this.targetTitle,
    required this.timestamp,
  });

  factory ActivityLog.fromMap(Map<String, dynamic> map) => ActivityLog(
        id: map['id'] as String,
        action: map['action'] as String,
        targetTitle: map['target_title'] as String,
        timestamp: map['timestamp'] as String,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'action': action,
        'target_title': targetTitle,
        'timestamp': timestamp,
      };
}
