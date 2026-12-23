import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_provider.dart';
import 'exam_detail_screen.dart';

class ExamsScreen extends StatefulWidget {
  const ExamsScreen({super.key});

  @override
  State<ExamsScreen> createState() => _ExamsScreenState();
}

class _ExamsScreenState extends State<ExamsScreen> {
  String? _selectedCategory;
  String? _selectedSubjectId;

  static const List<(String, String)> _categories = [
    ('fard_1', 'فروض المرحلة 1'),
    ('fard_2', 'فروض المرحلة 2'),
    ('homework', 'الفروض المنزلية'),
    ('term_1', 'امتحانات الدورة 1'),
    ('term_2', 'امتحانات الدورة 2'),
    ('past', 'سنوات سابقة'),
    ('mock', 'امتحانات تجريبية'),
    ('local_unified', 'الموحد المحلي'),
    ('regional_unified', 'الموحد الجهوي/الإقليمي'),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final cs = Theme.of(context).colorScheme;
    final subjects = provider.currentLevelSubjects;

    final exams = provider.currentLevelExams.where((e) {
      if (_selectedCategory != null && e.category != _selectedCategory) return false;
      if (_selectedSubjectId != null && e.subjectId != _selectedSubjectId) return false;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('مكتبة الفروض والامتحانات')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<String?>(
            value: _selectedSubjectId,
            decoration: const InputDecoration(labelText: 'المادة الدراسية'),
            items: [
              const DropdownMenuItem(value: null, child: Text('جميع المواد')),
              ...subjects.map((s) => DropdownMenuItem(value: s.id, child: Text(s.nameAr))),
            ],
            onChanged: (v) => setState(() => _selectedSubjectId = v),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                FilterChip(
                  label: const Text('الكل'),
                  selected: _selectedCategory == null,
                  onSelected: (_) => setState(() => _selectedCategory = null),
                ),
                const SizedBox(width: 6),
                ..._categories.map((c) => Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: FilterChip(
                        label: Text(c.$2),
                        selected: _selectedCategory == c.$1,
                        onSelected: (_) => setState(
                          () => _selectedCategory = _selectedCategory == c.$1 ? null : c.$1,
                        ),
                      ),
                    )),
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (exams.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.assignment_late_outlined, size: 42, color: cs.primary),
                    const SizedBox(height: 8),
                    const Text('لا توجد نماذج في هذا التصنيف حالياً لهذا المستوى.'),
                  ],
                ),
              ),
            )
          else
            ...exams.map((exam) {
              final subj = provider.subjectById(exam.subjectId);
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(14),
                  leading: CircleAvatar(
                    backgroundColor: cs.primaryContainer,
                    child: Icon(Icons.description_rounded, color: cs.primary),
                  ),
                  title: Text(exam.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text('${subj?.nameAr ?? ""} • ${exam.categoryAr}'),
                      Text(
                        'السنة: ${exam.academicYear} • المدة: ${exam.durationMinutes} دقيقة • الدورة ${exam.term}',
                        style: TextStyle(fontSize: 11.5, color: cs.onSurfaceVariant),
                      ),
                    ],
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (exam.isDownloaded) Icon(Icons.offline_pin_rounded, size: 18, color: cs.primary),
                      const Icon(Icons.arrow_forward_ios_rounded, size: 15),
                    ],
                  ),
                  onTap: () {
                    provider.incrementExamView(exam);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: exam)),
                    );
                  },
                ),
              );
            }),
        ],
      ),
    );
  }
}
