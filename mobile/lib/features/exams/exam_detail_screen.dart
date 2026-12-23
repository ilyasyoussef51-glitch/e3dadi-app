import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/models.dart';
import '../../core/providers/app_provider.dart';
import '../../core/services/pdf_service.dart';

class ExamDetailScreen extends StatefulWidget {
  final Exam exam;
  const ExamDetailScreen({super.key, required this.exam});

  @override
  State<ExamDetailScreen> createState() => _ExamDetailScreenState();
}

class _ExamDetailScreenState extends State<ExamDetailScreen> {
  final Map<int, String> _selectedAnswers = {};
  bool _showCorrection = false;
  bool _submitted = false;
  bool _exportingPdf = false;
  double _scoreOutOf20 = 0;

  void _submitInApp() {
    double earned = 0;
    double total = 0;
    for (int i = 0; i < widget.exam.questions.length; i++) {
      final q = widget.exam.questions[i];
      total += q.points;
      if (q.options.isNotEmpty && _selectedAnswers[i] == q.options.first) {
        earned += q.points;
      }
    }
    final score = total > 0 ? (earned / total) * 20.0 : 0.0;
    setState(() {
      _submitted = true;
      _showCorrection = true;
      _scoreOutOf20 = score;
    });

    context.read<AppProvider>().saveQuizAttempt(
          QuizAttempt(
            id: 'quiz_${DateTime.now().microsecondsSinceEpoch}',
            title: widget.exam.title,
            levelId: widget.exam.levelId,
            subjectId: widget.exam.subjectId,
            scoreOutOf20: score,
            totalQuestions: widget.exam.questions.length,
            correctCount: widget.exam.questions.asMap().entries.where((e) {
              final opts = e.value.options;
              return opts.isNotEmpty && _selectedAnswers[e.key] == opts.first;
            }).length,
            durationSeconds: widget.exam.durationMinutes * 60,
            createdAt: DateTime.now().toIso8601String().substring(0, 16).replaceFirst('T', ' '),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final exam = widget.exam;
    final subject = provider.subjectById(exam.subjectId);
    final level = provider.levelById(exam.levelId);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(subject?.nameAr ?? 'الامتحان'),
        actions: [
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
                      final file = await PdfService.instance.generateExamPdf(
                        exam,
                        subject?.nameAr ?? '',
                        level?.nameAr ?? '',
                      );
                      await provider.markExamDownloaded(exam);
                      if (context.mounted) {
                        await PdfService.instance.previewAndSharePdf(file, exam.title);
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
          Card(
            color: cs.primaryContainer.withValues(alpha: 0.4),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${level?.nameAr ?? ""} • ${subject?.nameAr ?? ""} • ${exam.categoryAr}',
                      style: TextStyle(color: cs.primary, fontWeight: FontWeight.bold, fontSize: 12)),
                  const SizedBox(height: 6),
                  Text(exam.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  Text('الدورة ${exam.term} • السنة: ${exam.academicYear} • المدة: ${exam.durationMinutes} دقيقة'),
                  const SizedBox(height: 6),
                  Text('سلم التنقيط: ${exam.gradingScale}', style: const TextStyle(fontSize: 12)),
                ],
              ),
            ),
          ),
          if (_submitted) ...[
            const SizedBox(height: 12),
            Card(
              color: Colors.green.withValues(alpha: 0.14),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Text(
                  'نتيجتك في هذا الامتحان: ${_scoreOutOf20.toStringAsFixed(2)} / 20',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
          const SizedBox(height: 14),
          ...exam.questions.asMap().entries.map((entry) {
            final idx = entry.key;
            final q = entry.value;
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('السؤال ${idx + 1}', style: TextStyle(color: cs.primary, fontWeight: FontWeight.bold)),
                        Chip(label: Text('${q.points} نقط'), visualDensity: VisualDensity.compact),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(q.prompt, style: const TextStyle(fontWeight: FontWeight.bold, height: 1.5)),
                    if (q.options.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      ...q.options.map((opt) => RadioListTile<String>(
                            dense: true,
                            value: opt,
                            groupValue: _selectedAnswers[idx],
                            title: Text(opt),
                            onChanged: _submitted ? null : (v) => setState(() => _selectedAnswers[idx] = v!),
                          )),
                    ],
                    if (_showCorrection) ...[
                      const Divider(),
                      Text('التصحيح: ${q.modelAnswer}',
                          style: TextStyle(color: cs.primary, fontWeight: FontWeight.w600)),
                    ],
                  ],
                ),
              ),
            );
          }),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => setState(() => _showCorrection = !_showCorrection),
                  icon: Icon(_showCorrection ? Icons.visibility_off : Icons.visibility),
                  label: Text(_showCorrection ? 'إخفاء التصحيح' : 'عرض التصحيح النموذجي'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _submitted ? null : _submitInApp,
                  icon: const Icon(Icons.check_circle_rounded),
                  label: const Text('تصحيح إجاباتي'),
                ),
              ),
            ],
          ),
          if (_showCorrection) ...[
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('ملخص التصحيح النموذجي:', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text(exam.modelCorrection, style: const TextStyle(height: 1.6)),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
