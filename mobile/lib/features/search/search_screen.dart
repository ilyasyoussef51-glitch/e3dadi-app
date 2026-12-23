import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_provider.dart';
import '../exams/exam_detail_screen.dart';
import '../exercises/exercise_session_screen.dart';
import '../lessons/lesson_detail_screen.dart';
import '../levels/subject_lessons_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _queryCtrl = TextEditingController();
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final q = _query.trim().toLowerCase();

    final matchedSubjects = q.isEmpty
        ? const []
        : provider.allSubjects
            .where((s) => s.nameAr.toLowerCase().contains(q) || s.nameFr.toLowerCase().contains(q))
            .toList();

    final matchedLessons = q.isEmpty
        ? const []
        : provider.allLessons
            .where((l) =>
                l.title.toLowerCase().contains(q) ||
                l.summary.toLowerCase().contains(q) ||
                l.keywords.any((k) => k.toLowerCase().contains(q)))
            .toList();

    final matchedExercises = q.isEmpty
        ? const []
        : provider.allExercises
            .where((e) =>
                e.question.toLowerCase().contains(q) || e.explanation.toLowerCase().contains(q))
            .toList();

    final matchedExams = q.isEmpty
        ? const []
        : provider.allExams
            .where((ex) =>
                ex.title.toLowerCase().contains(q) ||
                ex.modelCorrection.toLowerCase().contains(q) ||
                ex.categoryAr.toLowerCase().contains(q))
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _queryCtrl,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'ابحث عن درس، مادة، تمرين، امتحان أو تصحيح...',
            border: InputBorder.none,
            filled: false,
          ),
          onChanged: (v) => setState(() => _query = v),
        ),
        actions: [
          if (_query.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                _queryCtrl.clear();
                setState(() => _query = '');
              },
            ),
        ],
      ),
      body: q.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.manage_search_rounded, size: 64, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(height: 12),
                    const Text('البحث الذكي الشامل', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    const Text('اكتب كلمة مفتاحية مثل: فيتاغورس، المتطابقات، الذرة، الهضم، الموحد...',
                        textAlign: TextAlign.center),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (matchedSubjects.isEmpty &&
                    matchedLessons.isEmpty &&
                    matchedExercises.isEmpty &&
                    matchedExams.isEmpty)
                  const Center(child: Padding(padding: EdgeInsets.all(24), child: Text('لا توجد نتائج مطابقة.')))
                else ...[
                  if (matchedSubjects.isNotEmpty) ...[
                    const Text('المواد الدراسية', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    ...matchedSubjects.map((s) => ListTile(
                          leading: const Icon(Icons.book_rounded),
                          title: Text(s.nameAr),
                          subtitle: Text(provider.levelById(s.levelId)?.nameAr ?? ''),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => SubjectLessonsScreen(subject: s)),
                          ),
                        )),
                    const Divider(),
                  ],
                  if (matchedLessons.isNotEmpty) ...[
                    const Text('الدروس', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    ...matchedLessons.map((l) => ListTile(
                          leading: const Icon(Icons.article_rounded),
                          title: Text(l.title),
                          subtitle: Text('${provider.levelById(l.levelId)?.shortName ?? ""} • ${l.unitTitle}'),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => LessonDetailScreen(lesson: l)),
                          ),
                        )),
                    const Divider(),
                  ],
                  if (matchedExercises.isNotEmpty) ...[
                    const Text('التمارين', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    ...matchedExercises.map((e) => ListTile(
                          leading: const Icon(Icons.quiz_rounded),
                          title: Text(e.question, maxLines: 2, overflow: TextOverflow.ellipsis),
                          subtitle: Text(e.type.labelAr),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ExerciseSessionScreen(title: 'نتيجة البحث', exercises: [e]),
                            ),
                          ),
                        )),
                    const Divider(),
                  ],
                  if (matchedExams.isNotEmpty) ...[
                    const Text('الامتحانات والتصحيحات', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    ...matchedExams.map((ex) => ListTile(
                          leading: const Icon(Icons.assignment_rounded),
                          title: Text(ex.title),
                          subtitle: Text('${ex.categoryAr} • ${ex.academicYear}'),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: ex)),
                          ),
                        )),
                  ],
                ],
              ],
            ),
    );
  }
}
