import 'dart:convert';

class GlossaryTerm {
  final String id;
  final String levelId;
  final String subjectId;
  final String termAr;
  final String termFr;
  final String termEn;
  final String definitionAr;
  final String example;

  const GlossaryTerm({
    required this.id,
    required this.levelId,
    required this.subjectId,
    required this.termAr,
    required this.termFr,
    required this.termEn,
    required this.definitionAr,
    this.example = '',
  });

  factory GlossaryTerm.fromMap(Map<String, dynamic> map) => GlossaryTerm(
        id: map['id'] as String,
        levelId: map['level_id'] as String? ?? 'all',
        subjectId: map['subject_id'] as String? ?? 'all',
        termAr: map['term_ar'] as String,
        termFr: map['term_fr'] as String? ?? '',
        termEn: map['term_en'] as String? ?? '',
        definitionAr: map['definition_ar'] as String? ?? '',
        example: map['example'] as String? ?? '',
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'level_id': levelId,
        'subject_id': subjectId,
        'term_ar': termAr,
        'term_fr': termFr,
        'term_en': termEn,
        'definition_ar': definitionAr,
        'example': example,
      };
}

class VideoResource {
  final String id;
  final String levelId;
  final String subjectId;
  final String lessonId;
  final String title;
  final String sourceName;
  final String duration;
  final String url;
  final String notes;
  final bool isOfficial;

  const VideoResource({
    required this.id,
    required this.levelId,
    required this.subjectId,
    this.lessonId = '',
    required this.title,
    required this.sourceName,
    required this.duration,
    required this.url,
    this.notes = '',
    this.isOfficial = true,
  });

  factory VideoResource.fromMap(Map<String, dynamic> map) => VideoResource(
        id: map['id'] as String,
        levelId: map['level_id'] as String,
        subjectId: map['subject_id'] as String,
        lessonId: map['lesson_id'] as String? ?? '',
        title: map['title'] as String,
        sourceName: map['source_name'] as String? ?? 'مصدر تعليمي',
        duration: map['duration'] as String? ?? '',
        url: map['url'] as String? ?? '',
        notes: map['notes'] as String? ?? '',
        isOfficial: (map['is_official'] as int? ?? 1) == 1,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'level_id': levelId,
        'subject_id': subjectId,
        'lesson_id': lessonId,
        'title': title,
        'source_name': sourceName,
        'duration': duration,
        'url': url,
        'notes': notes,
        'is_official': isOfficial ? 1 : 0,
      };
}

class MindMapBranch {
  final String title;
  final List<String> points;
  final int colorHex;

  const MindMapBranch({
    required this.title,
    required this.points,
    this.colorHex = 0xFF0D7377,
  });

  factory MindMapBranch.fromJson(Map<String, dynamic> json) => MindMapBranch(
        title: json['title'] as String? ?? '',
        points: List<String>.from(json['points'] ?? const []),
        colorHex: json['colorHex'] as int? ?? 0xFF0D7377,
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        'points': points,
        'colorHex': colorHex,
      };
}

class MindMapResource {
  final String id;
  final String levelId;
  final String subjectId;
  final String lessonId;
  final String title;
  final String centralTopic;
  final List<MindMapBranch> branches;

  const MindMapResource({
    required this.id,
    required this.levelId,
    required this.subjectId,
    this.lessonId = '',
    required this.title,
    required this.centralTopic,
    required this.branches,
  });

  factory MindMapResource.fromMap(Map<String, dynamic> map) {
    final raw = map['branches_json'];
    final List<dynamic> list = raw is List
        ? raw
        : (raw is String && raw.isNotEmpty
            ? List<dynamic>.from(jsonDecode(raw) as List)
            : const []);
    return MindMapResource(
      id: map['id'] as String,
      levelId: map['level_id'] as String,
      subjectId: map['subject_id'] as String,
      lessonId: map['lesson_id'] as String? ?? '',
      title: map['title'] as String,
      centralTopic: map['central_topic'] as String? ?? '',
      branches: list
          .map((e) => MindMapBranch.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'level_id': levelId,
        'subject_id': subjectId,
        'lesson_id': lessonId,
        'title': title,
        'central_topic': centralTopic,
        'branches_json': jsonEncode(branches.map((b) => b.toJson()).toList()),
      };
}
