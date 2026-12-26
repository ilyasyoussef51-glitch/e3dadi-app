import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
                l.unitTitle.toLowerCase().contains(q) ||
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

    final matchedGlossary = q.isEmpty
        ? const []
        : provider.allGlossaryTerms
            .where((g) =>
                g.termAr.toLowerCase().contains(q) ||
                g.termFr.toLowerCase().contains(q) ||
                g.termEn.toLowerCase().contains(q) ||
                g.definitionAr.toLowerCase().contains(q))
            .toList();

    final matchedMindMaps = q.isEmpty
        ? const []
        : provider.allMindMaps
            .where((m) =>
                m.title.toLowerCase().contains(q) ||
                m.centralTopic.toLowerCase().contains(q))
            .toList();

    final matchedVideos = q.isEmpty
        ? const []
        : provider.allVideos
            .where((v) =>
                v.title.toLowerCase().contains(q) ||
                v.sourceName.toLowerCase().contains(q))
            .toList();

    final totalResults = matchedSubjects.length +
        matchedLessons.length +
        matchedExercises.length +
        matchedExams.length +
        matchedGlossary.length +
        matchedMindMaps.length +
        matchedVideos.length;

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _queryCtrl,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'ابحث في كامل الموسوعة (دروس، مصطلحات، امتحانات...) ',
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
                    Icon(Icons.manage_search_rounded,
                        size: 64, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(height: 12),
                    const Text('البحث الشامل داخل الموسوعة',
                        style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    const Text(
                      'ابحث عن الدروس، المواد، المصطلحات (عربي/فرنسي/إنجليزي)، الخرائط الذهنية، الفيديوهات، التمارين والامتحانات.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (totalResults == 0)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text('لا توجد نتائج مطابقة في الموسوعة.'),
                    ),
                  )
                else ...[
                  Text('تم العثور على $totalResults نتيجة',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  if (matchedSubjects.isNotEmpty) ...[
                    const _Header('المواد الدراسية'),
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
                    const _Header('الدروس والملخصات'),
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
                  if (matchedGlossary.isNotEmpty) ...[
                    const _Header('قاموس المصطلحات العلمية واللغوية'),
                    ...matchedGlossary.map((g) => ListTile(
                          leading: const Icon(Icons.translate_rounded),
                          title: Text('${g.termAr}  (${g.termFr})'),
                          subtitle: Text(g.definitionAr, maxLines: 2, overflow: TextOverflow.ellipsis),
                        )),
                    const Divider(),
                  ],
                  if (matchedMindMaps.isNotEmpty) ...[
                    const _Header('الخرائط الذهنية'),
                    ...matchedMindMaps.map((m) => ListTile(
                          leading: const Icon(Icons.account_tree_rounded),
                          title: Text(m.title),
                          subtitle: Text('الموضوع المركزي: ${m.centralTopic}'),
                        )),
                    const Divider(),
                  ],
                  if (matchedVideos.isNotEmpty) ...[
                    const _Header('مراجع الفيديو الرسمية'),
                    ...matchedVideos.map((v) => ListTile(
                          leading: const Icon(Icons.play_circle_fill_rounded),
                          title: Text(v.title),
                          subtitle: Text(v.sourceName),
                          trailing: IconButton(
                            icon: const Icon(Icons.copy_rounded),
                            onPressed: () {
                              Clipboard.setData(ClipboardData(text: v.url));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('تم نسخ الرابط الرسمي')),
                              );
                            },
                          ),
                        )),
                    const Divider(),
                  ],
                  if (matchedExercises.isNotEmpty) ...[
                    const _Header('بنك التمارين'),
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
                    const _Header('الامتحانات والتصحيحات'),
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

class _Header extends StatelessWidget {
  final String text;
  const _Header(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, bottom: 4),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14.5,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
