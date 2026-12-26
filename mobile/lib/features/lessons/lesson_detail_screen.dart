import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../core/models/models.dart';
import '../../core/providers/app_provider.dart';
import '../../core/services/pdf_service.dart';
import '../ai_tutor/ai_tutor_screen.dart';
import '../exams/exam_detail_screen.dart';
import '../exercises/exercise_session_screen.dart';

class LessonDetailScreen extends StatefulWidget {
  final Lesson lesson;
  const LessonDetailScreen({super.key, required this.lesson});

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  bool _exportingPdf = false;
  final Set<int> _revealedAnswers = {};

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final lesson = provider.allLessons.firstWhere(
      (l) => l.id == widget.lesson.id,
      orElse: () => widget.lesson,
    );
    final subject = provider.subjectById(lesson.subjectId);
    final level = provider.levelById(lesson.levelId);
    final linkedExercises = provider.allExercises
        .where((e) => e.lessonId == lesson.id)
        .toList();
    final linkedExams = provider.allExams
        .where((ex) => ex.subjectId == lesson.subjectId && ex.term == lesson.term)
        .toList();
    final linkedMindMaps = provider.allMindMaps
        .where((m) => m.lessonId == lesson.id || m.subjectId == lesson.subjectId)
        .toList();
    final linkedVideos = provider.allVideos
        .where((v) => v.lessonId == lesson.id || v.subjectId == lesson.subjectId)
        .toList();
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(subject?.nameAr ?? 'الدرس'),
        actions: [
          IconButton(
            tooltip: 'حفظ في المفضلة',
            icon: Icon(
              lesson.isFavorite ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
              color: lesson.isFavorite ? Colors.amber : null,
            ),
            onPressed: () => provider.toggleLessonFavorite(lesson),
          ),
          IconButton(
            tooltip: 'تحميل PDF',
            icon: _exportingPdf
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.picture_as_pdf_rounded),
            onPressed: _exportingPdf
                ? null
                : () async {
                    setState(() => _exportingPdf = true);
                    try {
                      final file = await PdfService.instance.generateLessonPdf(
                        lesson,
                        subject?.nameAr ?? '',
                        level?.nameAr ?? '',
                      );
                      await provider.markLessonDownloaded(lesson);
                      if (context.mounted) {
                        await PdfService.instance.previewAndSharePdf(file, lesson.title);
                      }
                    } finally {
                      if (mounted) setState(() => _exportingPdf = false);
                    }
                  },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cs.primaryContainer.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${level?.nameAr ?? ""} • الدورة ${lesson.term} • ${lesson.unitTitle}',
                  style: TextStyle(fontSize: 12, color: cs.primary, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Text(
                  lesson.title,
                  style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    ActionChip(
                      avatar: Icon(
                        lesson.isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                        size: 18,
                        color: lesson.isCompleted ? Colors.green : cs.primary,
                      ),
                      label: Text(lesson.isCompleted ? 'مكتمل' : 'تحديد كمكتمل'),
                      onPressed: () => provider.toggleLessonCompleted(lesson),
                    ),
                    ActionChip(
                      avatar: Icon(
                        lesson.isDownloaded ? Icons.offline_pin : Icons.download_rounded,
                        size: 18,
                        color: cs.primary,
                      ),
                      label: Text(lesson.isDownloaded ? 'محفوظ دون إنترنت' : 'حفظ دون إنترنت'),
                      onPressed: () => provider.markLessonDownloaded(lesson),
                    ),
                    ActionChip(
                      avatar: const Icon(Icons.psychology_rounded, size: 18, color: Color(0xFF6A1B9A)),
                      label: const Text('اسأل الأستاذ الذكي'),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AiTutorScreen(initialPrompt: 'اشرح لي درس ${lesson.title}'),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          if (lesson.isComingSoon) ...[
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(Icons.engineering_rounded, size: 48, color: cs.secondary),
                    const SizedBox(height: 10),
                    const Text(
                      'هذا الدرس قيد الإضافة',
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(lesson.explanation, textAlign: TextAlign.center),
                  ],
                ),
              ),
            ),
          ] else ...[
            _LessonSection(
              title: 'ملخص مبسط',
              icon: Icons.summarize_rounded,
              child: Text(lesson.summary, style: const TextStyle(height: 1.7)),
            ),
            _LessonSection(
              title: 'الشرح المفصل',
              icon: Icons.menu_book_rounded,
              child: Text(lesson.explanation, style: const TextStyle(height: 1.75)),
            ),
            if (lesson.rules.isNotEmpty)
              _LessonSection(
                title: 'القواعد والمفاهيم الأساسية',
                icon: Icons.rule_rounded,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: lesson.rules
                      .map((r) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.check_circle_outline, size: 18, color: cs.primary),
                                const SizedBox(width: 8),
                                Expanded(child: Text(r, style: const TextStyle(height: 1.5))),
                              ],
                            ),
                          ))
                      .toList(),
                ),
              ),
            if (lesson.examples.isNotEmpty)
              _LessonSection(
                title: 'أمثلة تطبيقية',
                icon: Icons.lightbulb_outline_rounded,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: lesson.examples
                      .map((e) => Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: cs.secondaryContainer.withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(e, style: const TextStyle(height: 1.5)),
                          ))
                      .toList(),
                ),
              ),
            if (lesson.tables.isNotEmpty)
              ...lesson.tables.map((t) => _LessonSection(
                    title: t.title,
                    icon: Icons.table_chart_rounded,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        columns: t.headers
                            .map((h) => DataColumn(
                                label: Text(h, style: const TextStyle(fontWeight: FontWeight.bold))))
                            .toList(),
                        rows: t.rows
                            .map((r) => DataRow(cells: r.map((c) => DataCell(Text(c))).toList()))
                            .toList(),
                      ),
                    ),
                  )),
            if (lesson.comprehensionQuestions.isNotEmpty)
              _LessonSection(
                title: 'أسئلة لفهم الدرس',
                icon: Icons.help_outline_rounded,
                child: Column(
                  children: lesson.comprehensionQuestions.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final q = entry.value;
                    final revealed = _revealedAnswers.contains(idx);
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: cs.outlineVariant),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('س: ${q.question}', style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          if (revealed)
                            Text('ج: ${q.answer}', style: TextStyle(color: cs.primary, fontWeight: FontWeight.w600))
                          else
                            TextButton(
                              onPressed: () => setState(() => _revealedAnswers.add(idx)),
                              child: const Text('إظهار الجواب'),
                            ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            if (linkedExercises.isNotEmpty) ...[
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ExerciseSessionScreen(
                      title: 'تمارين: ${lesson.title}',
                      exercises: linkedExercises,
                    ),
                  ),
                ),
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text('حل التمارين المرتبطة بالدرس (${linkedExercises.length})'),
              ),
            ],
            if (linkedExams.isNotEmpty)
              _LessonSection(
                title: 'فروض وامتحانات مرتبطة بهذه الوحدة',
                icon: Icons.assignment_rounded,
                child: Column(
                  children: linkedExams
                      .map((ex) => ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(Icons.description_rounded, color: cs.secondary),
                            title: Text(ex.title, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold)),
                            subtitle: Text('${ex.categoryAr} • ${ex.academicYear}'),
                            trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 15),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: ex)),
                            ),
                          ))
                      .toList(),
                ),
              ),
            if (linkedMindMaps.isNotEmpty)
              _LessonSection(
                title: 'خرائط ذهنية وملخصات بصرية مرتبطة',
                icon: Icons.account_tree_rounded,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: linkedMindMaps
                      .map((m) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(m.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                                const SizedBox(height: 6),
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 6,
                                  children: m.branches
                                      .map((b) => Chip(
                                            label: Text(b.title, style: const TextStyle(fontSize: 11.5)),
                                            backgroundColor: Color(b.colorHex).withValues(alpha: 0.14),
                                          ))
                                      .toList(),
                                ),
                              ],
                            ),
                          ))
                      .toList(),
                ),
              ),
            if (linkedVideos.isNotEmpty)
              _LessonSection(
                title: 'مراجع فيديو رسمية للدرس',
                icon: Icons.play_lesson_rounded,
                child: Column(
                  children: linkedVideos
                      .map((v) => ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(Icons.play_circle_fill_rounded, color: cs.primary),
                            title: Text(v.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                            subtitle: Text(v.sourceName),
                            trailing: IconButton(
                              tooltip: 'نسخ الرابط',
                              icon: const Icon(Icons.copy_rounded, size: 18),
                              onPressed: () {
                                Clipboard.setData(ClipboardData(text: v.url));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('تم نسخ الرابط الرسمي')),
                                );
                              },
                            ),
                          ))
                      .toList(),
                ),
              ),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _LessonSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _LessonSection({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(top: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: cs.primary, size: 20),
                const SizedBox(width: 8),
                Text(title, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800)),
              ],
            ),
            const Divider(height: 18),
            child,
          ],
        ),
      ),
    );
  }
}
