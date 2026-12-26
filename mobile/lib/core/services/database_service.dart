import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../data/moroccan_curriculum_seed.dart';
import '../data/seed_encyclopedia.dart';
import '../models/encyclopedia_models.dart';
import '../models/models.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._();
  DatabaseService._();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB('e3dadi_v1.db');
    return _db!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);
    return openDatabase(
      path,
      version: 3,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    await _createEncyclopediaTables(db);
    await _seedInitialData(db);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE levels (
        id TEXT PRIMARY KEY,
        name_ar TEXT NOT NULL,
        short_name TEXT NOT NULL,
        description_ar TEXT,
        order_index INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE subjects (
        id TEXT PRIMARY KEY,
        level_id TEXT NOT NULL,
        name_ar TEXT NOT NULL,
        name_fr TEXT,
        icon_name TEXT,
        color_hex INTEGER,
        description_ar TEXT,
        order_index INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE lessons (
        id TEXT PRIMARY KEY,
        level_id TEXT NOT NULL,
        subject_id TEXT NOT NULL,
        term INTEGER,
        unit_title TEXT,
        title TEXT NOT NULL,
        summary TEXT,
        explanation TEXT,
        rules_json TEXT,
        examples_json TEXT,
        tables_json TEXT,
        comprehension_json TEXT,
        keywords_json TEXT,
        is_coming_soon INTEGER DEFAULT 0,
        is_favorite INTEGER DEFAULT 0,
        is_completed INTEGER DEFAULT 0,
        is_downloaded INTEGER DEFAULT 0,
        created_at TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE exercises (
        id TEXT PRIMARY KEY,
        level_id TEXT NOT NULL,
        subject_id TEXT NOT NULL,
        lesson_id TEXT,
        type TEXT NOT NULL,
        difficulty TEXT,
        question TEXT NOT NULL,
        options_json TEXT,
        correct_answer TEXT NOT NULL,
        explanation TEXT,
        points INTEGER DEFAULT 2
      )
    ''');

    await db.execute('''
      CREATE TABLE exams (
        id TEXT PRIMARY KEY,
        level_id TEXT NOT NULL,
        subject_id TEXT NOT NULL,
        category TEXT NOT NULL,
        term INTEGER,
        academic_year TEXT,
        duration_minutes INTEGER,
        title TEXT NOT NULL,
        questions_json TEXT,
        grading_scale TEXT,
        model_correction TEXT,
        views_count INTEGER DEFAULT 0,
        is_downloaded INTEGER DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE quiz_attempts (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        level_id TEXT NOT NULL,
        subject_id TEXT NOT NULL,
        score_out_of_20 REAL NOT NULL,
        total_questions INTEGER NOT NULL,
        correct_count INTEGER NOT NULL,
        duration_seconds INTEGER NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE notifications (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        body TEXT NOT NULL,
        type TEXT,
        is_read INTEGER DEFAULT 0,
        created_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE activity_logs (
        id TEXT PRIMARY KEY,
        action TEXT NOT NULL,
        target_title TEXT NOT NULL,
        timestamp TEXT NOT NULL
      )
    ''');

    await _createEncyclopediaTables(db);
    await _seedInitialData(db);
  }

  Future<void> _createEncyclopediaTables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS glossary_terms (
        id TEXT PRIMARY KEY,
        level_id TEXT,
        subject_id TEXT,
        term_ar TEXT NOT NULL,
        term_fr TEXT,
        term_en TEXT,
        definition_ar TEXT,
        example TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS video_resources (
        id TEXT PRIMARY KEY,
        level_id TEXT NOT NULL,
        subject_id TEXT NOT NULL,
        lesson_id TEXT,
        title TEXT NOT NULL,
        source_name TEXT,
        duration TEXT,
        url TEXT,
        notes TEXT,
        is_official INTEGER DEFAULT 1
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS mind_maps (
        id TEXT PRIMARY KEY,
        level_id TEXT NOT NULL,
        subject_id TEXT NOT NULL,
        lesson_id TEXT,
        title TEXT NOT NULL,
        central_topic TEXT,
        branches_json TEXT
      )
    ''');

    // Scalability indexes for fast queries across tens of thousands of resources
    await db.execute('CREATE INDEX IF NOT EXISTS idx_lessons_level_subj ON lessons(level_id, subject_id)');
    await db.execute('CREATE INDEX IF NOT EXISTS idx_exercises_level_subj ON exercises(level_id, subject_id)');
    await db.execute('CREATE INDEX IF NOT EXISTS idx_exercises_lesson ON exercises(lesson_id)');
    await db.execute('CREATE INDEX IF NOT EXISTS idx_exams_level_subj ON exams(level_id, subject_id)');
    await db.execute('CREATE INDEX IF NOT EXISTS idx_glossary_level_subj ON glossary_terms(level_id, subject_id)');
    await db.execute('CREATE INDEX IF NOT EXISTS idx_videos_level_subj ON video_resources(level_id, subject_id)');
    await db.execute('CREATE INDEX IF NOT EXISTS idx_mindmaps_level_subj ON mind_maps(level_id, subject_id)');
  }

  Future<void> _seedInitialData(Database db) async {
    final batch = db.batch();
    for (final l in MoroccanCurriculumSeed.levels) {
      batch.insert('levels', l.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
    }
    for (final s in MoroccanCurriculumSeed.subjects) {
      batch.insert('subjects', s.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
    }
    for (final lesson in MoroccanCurriculumSeed.lessons) {
      batch.insert('lessons', lesson.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
    }
    for (final ex in MoroccanCurriculumSeed.exercises) {
      batch.insert('exercises', ex.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
    }
    for (final exam in MoroccanCurriculumSeed.exams) {
      batch.insert('exams', exam.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
    }
    for (final notif in MoroccanCurriculumSeed.initialNotifications) {
      batch.insert('notifications', notif.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
    }
    for (final g in seedGlossaryTerms) {
      batch.insert('glossary_terms', g.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
    }
    for (final v in seedVideoResources) {
      batch.insert('video_resources', v.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
    }
    for (final m in seedMindMaps) {
      batch.insert('mind_maps', m.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
    }
    await batch.commit(noResult: true);
  }

  Future<List<StudyLevel>> getLevels() async {
    final db = await database;
    final rows = await db.query('levels', orderBy: 'order_index ASC');
    return rows.map(StudyLevel.fromMap).toList();
  }

  Future<List<Subject>> getSubjects({String? levelId}) async {
    final db = await database;
    final rows = await db.query(
      'subjects',
      where: levelId != null ? 'level_id = ?' : null,
      whereArgs: levelId != null ? [levelId] : null,
      orderBy: 'order_index ASC',
    );
    return rows.map(Subject.fromMap).toList();
  }

  Future<List<Lesson>> getLessons({String? levelId, String? subjectId}) async {
    final db = await database;
    String? where;
    List<Object?>? args;
    if (levelId != null && subjectId != null) {
      where = 'level_id = ? AND subject_id = ?';
      args = [levelId, subjectId];
    } else if (levelId != null) {
      where = 'level_id = ?';
      args = [levelId];
    } else if (subjectId != null) {
      where = 'subject_id = ?';
      args = [subjectId];
    }
    final rows = await db.query('lessons', where: where, whereArgs: args, orderBy: 'term ASC, created_at DESC');
    return rows.map(Lesson.fromMap).toList();
  }

  Future<void> updateLessonFlags(String id, {bool? isFavorite, bool? isCompleted, bool? isDownloaded}) async {
    final db = await database;
    final map = <String, Object?>{};
    if (isFavorite != null) map['is_favorite'] = isFavorite ? 1 : 0;
    if (isCompleted != null) map['is_completed'] = isCompleted ? 1 : 0;
    if (isDownloaded != null) map['is_downloaded'] = isDownloaded ? 1 : 0;
    if (map.isNotEmpty) {
      await db.update('lessons', map, where: 'id = ?', whereArgs: [id]);
    }
  }

  Future<List<Exercise>> getExercises({String? levelId, String? subjectId, String? lessonId}) async {
    final db = await database;
    final clauses = <String>[];
    final args = <Object?>[];
    if (levelId != null) {
      clauses.add('level_id = ?');
      args.add(levelId);
    }
    if (subjectId != null) {
      clauses.add('subject_id = ?');
      args.add(subjectId);
    }
    if (lessonId != null) {
      clauses.add('lesson_id = ?');
      args.add(lessonId);
    }
    final rows = await db.query(
      'exercises',
      where: clauses.isEmpty ? null : clauses.join(' AND '),
      whereArgs: args.isEmpty ? null : args,
    );
    return rows.map(Exercise.fromMap).toList();
  }

  Future<List<Exam>> getExams({String? levelId, String? subjectId, String? category}) async {
    final db = await database;
    final clauses = <String>[];
    final args = <Object?>[];
    if (levelId != null) {
      clauses.add('level_id = ?');
      args.add(levelId);
    }
    if (subjectId != null) {
      clauses.add('subject_id = ?');
      args.add(subjectId);
    }
    if (category != null) {
      clauses.add('category = ?');
      args.add(category);
    }
    final rows = await db.query(
      'exams',
      where: clauses.isEmpty ? null : clauses.join(' AND '),
      whereArgs: args.isEmpty ? null : args,
      orderBy: 'views_count DESC',
    );
    return rows.map(Exam.fromMap).toList();
  }

  Future<void> updateExamFlags(String id, {bool? isDownloaded, int? viewsCount}) async {
    final db = await database;
    final map = <String, Object?>{};
    if (isDownloaded != null) map['is_downloaded'] = isDownloaded ? 1 : 0;
    if (viewsCount != null) map['views_count'] = viewsCount;
    if (map.isNotEmpty) {
      await db.update('exams', map, where: 'id = ?', whereArgs: [id]);
    }
  }

  Future<List<QuizAttempt>> getQuizAttempts() async {
    final db = await database;
    final rows = await db.query('quiz_attempts', orderBy: 'created_at DESC');
    return rows.map(QuizAttempt.fromMap).toList();
  }

  Future<void> insertQuizAttempt(QuizAttempt attempt) async {
    final db = await database;
    await db.insert('quiz_attempts', attempt.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<AppNotification>> getNotifications() async {
    final db = await database;
    final rows = await db.query('notifications', orderBy: 'created_at DESC');
    return rows.map(AppNotification.fromMap).toList();
  }

  Future<void> markNotificationRead(String id) async {
    final db = await database;
    await db.update('notifications', {'is_read': 1}, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> insertNotification(AppNotification notif) async {
    final db = await database;
    await db.insert('notifications', notif.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<ActivityLog>> getActivityLogs() async {
    final db = await database;
    final rows = await db.query('activity_logs', orderBy: 'timestamp DESC', limit: 30);
    return rows.map(ActivityLog.fromMap).toList();
  }

  Future<void> insertActivityLog(ActivityLog log) async {
    final db = await database;
    await db.insert('activity_logs', log.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<GlossaryTerm>> getGlossaryTerms({String? levelId, String? subjectId}) async {
    final db = await database;
    final clauses = <String>[];
    final args = <Object?>[];
    if (levelId != null) {
      clauses.add('level_id = ?');
      args.add(levelId);
    }
    if (subjectId != null) {
      clauses.add('subject_id = ?');
      args.add(subjectId);
    }
    final rows = await db.query(
      'glossary_terms',
      where: clauses.isEmpty ? null : clauses.join(' AND '),
      whereArgs: args.isEmpty ? null : args,
      orderBy: 'term_ar ASC',
    );
    return rows.map(GlossaryTerm.fromMap).toList();
  }

  Future<List<VideoResource>> getVideoResources({String? levelId, String? subjectId}) async {
    final db = await database;
    final clauses = <String>[];
    final args = <Object?>[];
    if (levelId != null) {
      clauses.add('level_id = ?');
      args.add(levelId);
    }
    if (subjectId != null) {
      clauses.add('subject_id = ?');
      args.add(subjectId);
    }
    final rows = await db.query(
      'video_resources',
      where: clauses.isEmpty ? null : clauses.join(' AND '),
      whereArgs: args.isEmpty ? null : args,
    );
    return rows.map(VideoResource.fromMap).toList();
  }

  Future<List<MindMapResource>> getMindMaps({String? levelId, String? subjectId}) async {
    final db = await database;
    final clauses = <String>[];
    final args = <Object?>[];
    if (levelId != null) {
      clauses.add('level_id = ?');
      args.add(levelId);
    }
    if (subjectId != null) {
      clauses.add('subject_id = ?');
      args.add(subjectId);
    }
    final rows = await db.query(
      'mind_maps',
      where: clauses.isEmpty ? null : clauses.join(' AND '),
      whereArgs: args.isEmpty ? null : args,
    );
    return rows.map(MindMapResource.fromMap).toList();
  }

  Future<void> upsertSyncedData({
    List<StudyLevel>? levels,
    List<Subject>? subjects,
    List<Lesson>? lessons,
    List<Exercise>? exercises,
    List<Exam>? exams,
    List<AppNotification>? notifications,
    List<GlossaryTerm>? glossaryTerms,
    List<VideoResource>? videos,
    List<MindMapResource>? mindMaps,
  }) async {
    final db = await database;
    final batch = db.batch();
    if (levels != null) {
      for (final lv in levels) {
        batch.insert('levels', lv.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
      }
    }
    if (subjects != null) {
      for (final s in subjects) {
        batch.insert('subjects', s.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
      }
    }
    if (lessons != null) {
      for (final l in lessons) {
        batch.insert('lessons', l.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
      }
    }
    if (exercises != null) {
      for (final e in exercises) {
        batch.insert('exercises', e.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
      }
    }
    if (exams != null) {
      for (final ex in exams) {
        batch.insert('exams', ex.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
      }
    }
    if (notifications != null) {
      for (final n in notifications) {
        batch.insert('notifications', n.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
      }
    }
    if (glossaryTerms != null) {
      for (final g in glossaryTerms) {
        batch.insert('glossary_terms', g.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
      }
    }
    if (videos != null) {
      for (final v in videos) {
        batch.insert('video_resources', v.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
      }
    }
    if (mindMaps != null) {
      for (final m in mindMaps) {
        batch.insert('mind_maps', m.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
      }
    }
    await batch.commit(noResult: true);
  }
}
