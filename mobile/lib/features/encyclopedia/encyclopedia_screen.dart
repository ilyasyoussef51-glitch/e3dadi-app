import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../core/models/encyclopedia_models.dart';
import '../../core/providers/app_provider.dart';
import '../../core/services/pdf_service.dart';
import '../exams/exam_detail_screen.dart';
import '../lessons/lesson_detail_screen.dart';
import '../search/search_screen.dart';

class EncyclopediaScreen extends StatefulWidget {
  const EncyclopediaScreen({super.key});

  @override
  State<EncyclopediaScreen> createState() => _EncyclopediaScreenState();
}

class _EncyclopediaScreenState extends State<EncyclopediaScreen> {
  String _glossaryQuery = '';
  bool _filterByLevel = false;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final cs = Theme.of(context).colorScheme;
    final currentLevel = provider.levelById(provider.selectedLevelId);

    final glossary = provider.allGlossaryTerms.where((g) {
      if (_filterByLevel && g.levelId != provider.selectedLevelId) return false;
      if (_glossaryQuery.trim().isEmpty) return true;
      final q = _glossaryQuery.trim().toLowerCase();
      return g.termAr.toLowerCase().contains(q) ||
          g.termFr.toLowerCase().contains(q) ||
          g.termEn.toLowerCase().contains(q) ||
          g.definitionAr.toLowerCase().contains(q);
    }).toList();

    final mindMaps = _filterByLevel
        ? provider.allMindMaps.where((m) => m.levelId == provider.selectedLevelId).toList()
        : provider.allMindMaps;

    final videos = _filterByLevel
        ? provider.allVideos.where((v) => v.levelId == provider.selectedLevelId).toList()
        : provider.allVideos;

    final pdfLessons = provider.currentLevelLessons.where((l) => !l.isComingSoon).toList();
    final pdfExams = provider.currentLevelExams;

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('موسوعة إعدادي الرقمية'),
          actions: [
            IconButton(
              tooltip: 'البحث الشامل في الموسوعة',
              icon: const Icon(Icons.search_rounded),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SearchScreen()),
              ),
            ),
            IconButton(
              tooltip: _filterByLevel ? 'عرض جميع المستويات' : 'تصفية حسب المستوى الحالي',
              icon: Icon(
                _filterByLevel ? Icons.filter_alt_rounded : Icons.filter_alt_outlined,
                color: _filterByLevel ? cs.primary : null,
              ),
              onPressed: () => setState(() => _filterByLevel = !_filterByLevel),
            ),
          ],
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(icon: Icon(Icons.translate_rounded), text: 'القاموس'),
              Tab(icon: Icon(Icons.account_tree_rounded), text: 'الخرائط الذهنية'),
              Tab(icon: Icon(Icons.picture_as_pdf_rounded), text: 'مكتبة PDF'),
              Tab(icon: Icon(Icons.play_lesson_rounded), text: 'الفيديوهات'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // 1. Glossary Tab
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TextField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search_rounded),
                    hintText: 'ابحث بالعربية أو الفرنسية أو الإنجليزية...',
                  ),
                  onChanged: (v) => setState(() => _glossaryQuery = v),
                ),
                const SizedBox(height: 10),
                Text(
                  '${glossary.length} مصطلح علمي ولغوي${_filterByLevel ? " (${currentLevel?.shortName ?? ""})" : ""}',
                  style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 10),
                ...glossary.map((g) => Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(g.termAr,
                                      style: TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.bold,
                                          color: cs.primary)),
                                ),
                                Chip(
                                  label: Text(provider.levelById(g.levelId)?.shortName ?? 'عام',
                                      style: const TextStyle(fontSize: 10.5)),
                                  visualDensity: VisualDensity.compact,
                                ),
                              ],
                            ),
                            if (g.termFr.isNotEmpty || g.termEn.isNotEmpty)
                              Text(
                                '${g.termFr}${g.termEn.isNotEmpty ? "  •  ${g.termEn}" : ""}',
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: cs.secondary),
                              ),
                            const SizedBox(height: 6),
                            Text(g.definitionAr, style: const TextStyle(height: 1.5)),
                            if (g.example.isNotEmpty) ...[
                              const SizedBox(height: 6),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: cs.surfaceContainerHighest.withValues(alpha: 0.5),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text('مثال: ${g.example}',
                                    style: const TextStyle(fontSize: 12)),
                              ),
                            ],
                          ],
                        ),
                      ),
                    )),
              ],
            ),

            // 2. Mind Maps Tab
            ListView(
              padding: const EdgeInsets.all(16),
              children: mindMaps.isEmpty
                  ? const [Center(child: Text('لا توجد خرائط ذهنية لهذا المستوى حالياً.'))]
                  : mindMaps.map((m) => _MindMapCard(mindMap: m)).toList(),
            ),

            // 3. PDF Library Tab
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  color: cs.primaryContainer.withValues(alpha: 0.35),
                  child: const ListTile(
                    leading: Icon(Icons.verified_user_rounded),
                    title: Text('مكتبة PDF قابلة للتحميل دون إنترنت'),
                    subtitle: Text('تُنشأ الملفات محلياً بخط عربي واضح وتحترم حقوق التأليف.'),
                  ),
                ),
                const SizedBox(height: 12),
                Text('ملخصات ودروس ${currentLevel?.nameAr ?? ""} (${pdfLessons.length})',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 8),
                ...pdfLessons.map((lesson) {
                  final subj = provider.subjectById(lesson.subjectId);
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: Icon(Icons.picture_as_pdf_rounded, color: cs.primary),
                      title: Text(lesson.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                      subtitle: Text('${subj?.nameAr ?? ""} • الدورة ${lesson.term}'),
                      trailing: IconButton(
                        tooltip: 'تصدير وحفظ PDF',
                        icon: Icon(lesson.isDownloaded ? Icons.offline_pin_rounded : Icons.download_rounded,
                            color: cs.primary),
                        onPressed: () async {
                          final file = await PdfService.instance.generateLessonPdf(
                            lesson,
                            subj?.nameAr ?? '',
                            currentLevel?.nameAr ?? '',
                          );
                          await provider.markLessonDownloaded(lesson);
                          if (context.mounted) {
                            await PdfService.instance.previewAndSharePdf(file, lesson.title);
                          }
                        },
                      ),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => LessonDetailScreen(lesson: lesson)),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 14),
                Text('فروض وامتحانات PDF (${pdfExams.length})',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 8),
                ...pdfExams.map((exam) {
                  final subj = provider.subjectById(exam.subjectId);
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: Icon(Icons.assignment_rounded, color: cs.secondary),
                      title: Text(exam.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                      subtitle: Text('${subj?.nameAr ?? ""} • ${exam.categoryAr}'),
                      trailing: IconButton(
                        tooltip: 'تصدير الامتحان PDF',
                        icon: const Icon(Icons.download_rounded),
                        onPressed: () async {
                          final file = await PdfService.instance.generateExamPdf(
                            exam,
                            subj?.nameAr ?? '',
                            currentLevel?.nameAr ?? '',
                          );
                          await provider.markExamDownloaded(exam);
                          if (context.mounted) {
                            await PdfService.instance.previewAndSharePdf(file, exam.title);
                          }
                        },
                      ),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: exam)),
                      ),
                    ),
                  );
                }),
              ],
            ),

            // 4. Educational Videos Tab
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  color: cs.secondaryContainer.withValues(alpha: 0.4),
                  child: const ListTile(
                    leading: Icon(Icons.copyright_rounded),
                    title: Text('مراجع فيديو رسمية وموثوقة'),
                    subtitle: Text('احتراماً لحقوق النشر، نربط فقط بالمصادر الرسمية مثل منصة تلميذ تيس ووزارة التربية الوطنية.'),
                  ),
                ),
                const SizedBox(height: 12),
                ...videos.map((v) => Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: cs.primaryContainer,
                          child: Icon(Icons.play_circle_fill_rounded, color: cs.primary),
                        ),
                        title: Text(v.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${v.sourceName} • ${v.duration}',
                                style: TextStyle(color: cs.primary, fontSize: 12)),
                            if (v.notes.isNotEmpty)
                              Text(v.notes, style: const TextStyle(fontSize: 11.5)),
                          ],
                        ),
                        trailing: IconButton(
                          tooltip: 'نسخ الرابط الرسمي',
                          icon: const Icon(Icons.copy_rounded),
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: v.url));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('تم نسخ الرابط: ${v.url}')),
                            );
                          },
                        ),
                      ),
                    )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MindMapCard extends StatelessWidget {
  final MindMapResource mindMap;
  const _MindMapCard({required this.mindMap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(mindMap.title, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: cs.primary,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  mindMap.centralTopic,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
            ),
            const SizedBox(height: 12),
            ...mindMap.branches.map((branch) {
              final color = Color(branch.colorHex);
              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14),
                  border: Border(right: BorderSide(color: color, width: 4)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(branch.title, style: TextStyle(fontWeight: FontWeight.bold, color: color)),
                    const SizedBox(height: 4),
                    ...branch.points.map((p) => Text('• $p', style: const TextStyle(fontSize: 13, height: 1.4))),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
