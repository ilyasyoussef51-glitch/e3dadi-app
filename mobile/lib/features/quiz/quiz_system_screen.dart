import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/models.dart';
import '../../core/providers/app_provider.dart';

class QuizSystemScreen extends StatefulWidget {
  const QuizSystemScreen({super.key});

  @override
  State<QuizSystemScreen> createState() => _QuizSystemScreenState();
}

class _QuizSystemScreenState extends State<QuizSystemScreen> {
  String _mode = 'comprehensive'; // 'comprehensive', 'subject', 'lesson'
  String? _selectedSubjectId;
  String? _selectedLessonId;

  bool _inSession = false;
  bool _finished = false;
  List<Exercise> _questions = [];
  final Map<int, String> _answers = {};
  int _remainingSeconds = 300;
  int _totalSeconds = 300;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startQuiz(AppProvider provider) {
    List<Exercise> pool = provider.currentLevelExercises;
    String title = 'اختبار شامل (${provider.levelById(provider.selectedLevelId)?.shortName ?? ""})';

    if (_mode == 'subject' && _selectedSubjectId != null) {
      pool = pool.where((e) => e.subjectId == _selectedSubjectId).toList();
      title = 'اختبار مادة ${provider.subjectById(_selectedSubjectId!)?.nameAr ?? ""}';
    } else if (_mode == 'lesson' && _selectedLessonId != null) {
      pool = pool.where((e) => e.lessonId == _selectedLessonId).toList();
    }

    if (pool.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لا توجد أسئلة كافية لهذا الاختيار، جرب الاختبار الشامل.')),
      );
      return;
    }

    _questions = pool.take(10).toList();
    _answers.clear();
    _totalSeconds = _questions.length * 60;
    _remainingSeconds = _totalSeconds;
    setState(() {
      _inSession = true;
      _finished = false;
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (_remainingSeconds <= 1) {
        t.cancel();
        _finishQuiz(title);
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  void _finishQuiz(String title) {
    _timer?.cancel();
    int correct = 0;
    for (int i = 0; i < _questions.length; i++) {
      if (_answers[i] == _questions[i].correctAnswer) correct++;
    }
    final score20 = _questions.isEmpty ? 0.0 : (correct / _questions.length) * 20.0;
    final provider = context.read<AppProvider>();
    provider.saveQuizAttempt(
      QuizAttempt(
        id: 'q_${DateTime.now().microsecondsSinceEpoch}',
        title: title,
        levelId: provider.selectedLevelId,
        subjectId: _selectedSubjectId ?? 'all',
        scoreOutOf20: score20,
        totalQuestions: _questions.length,
        correctCount: correct,
        durationSeconds: _totalSeconds - _remainingSeconds,
        createdAt: DateTime.now().toIso8601String().substring(0, 16).replaceFirst('T', ' '),
      ),
    );
    setState(() => _finished = true);
  }

  String _formatTime(int sec) {
    final m = (sec ~/ 60).toString().padLeft(2, '0');
    final s = (sec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final cs = Theme.of(context).colorScheme;
    final subjects = provider.currentLevelSubjects;
    final lessons = provider.currentLevelLessons.where((l) => !l.isComingSoon).toList();

    if (_inSession && _finished) {
      int correct = 0;
      for (int i = 0; i < _questions.length; i++) {
        if (_answers[i] == _questions[i].correctAnswer) correct++;
      }
      final score20 = _questions.isEmpty ? 0.0 : (correct / _questions.length) * 20.0;

      return Scaffold(
        appBar: AppBar(title: const Text('نتيجة الاختبار')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              color: cs.primaryContainer.withValues(alpha: 0.4),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text('${score20.toStringAsFixed(2)} / 20',
                        style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: cs.primary)),
                    const SizedBox(height: 6),
                    Text('الإجابات الصحيحة: $correct من ${_questions.length}'),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () => setState(() {
                        _inSession = false;
                        _finished = false;
                      }),
                      child: const Text('العودة إلى قائمة الاختبارات'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text('مراجعة الأخطاء والإجابات الصحيحة:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            ..._questions.asMap().entries.map((entry) {
              final i = entry.key;
              final q = entry.value;
              final userAns = _answers[i];
              final ok = userAns == q.correctAnswer;
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${i + 1}. ${q.question}', style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(
                        'إجابتك: ${userAns ?? "لم تجب"}',
                        style: TextStyle(color: ok ? Colors.green : Colors.red, fontWeight: FontWeight.w600),
                      ),
                      if (!ok)
                        Text('الإجابة الصحيحة: ${q.correctAnswer}',
                            style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('الشرح: ${q.explanation}', style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      );
    }

    if (_inSession) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('اختبار تفاعلي'),
          actions: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: _remainingSeconds < 60 ? cs.errorContainer : cs.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.timer_rounded, size: 18),
                  const SizedBox(width: 4),
                  Text(_formatTime(_remainingSeconds), style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ..._questions.asMap().entries.map((entry) {
              final i = entry.key;
              final q = entry.value;
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('سؤال ${i + 1}: ${q.question}',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      ...q.options.map((opt) => RadioListTile<String>(
                            dense: true,
                            value: opt,
                            groupValue: _answers[i],
                            title: Text(opt),
                            onChanged: (v) => setState(() => _answers[i] = v!),
                          )),
                    ],
                  ),
                ),
              );
            }),
            FilledButton.icon(
              onPressed: () => _finishQuiz('اختبار تفاعلي'),
              icon: const Icon(Icons.done_all_rounded),
              label: const Text('إنهاء الاختبار وحساب النتيجة من 20'),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('نظام الاختبارات التفاعلي')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('إعداد اختبار جديد', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'comprehensive', label: Text('شامل')),
                      ButtonSegment(value: 'subject', label: Text('حسب المادة')),
                      ButtonSegment(value: 'lesson', label: Text('حسب الدرس')),
                    ],
                    selected: {_mode},
                    onSelectionChanged: (s) => setState(() => _mode = s.first),
                  ),
                  if (_mode == 'subject') ...[
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String?>(
                      value: _selectedSubjectId,
                      decoration: const InputDecoration(labelText: 'اختر المادة'),
                      items: subjects.map((s) => DropdownMenuItem(value: s.id, child: Text(s.nameAr))).toList(),
                      onChanged: (v) => setState(() => _selectedSubjectId = v),
                    ),
                  ],
                  if (_mode == 'lesson') ...[
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String?>(
                      value: _selectedLessonId,
                      decoration: const InputDecoration(labelText: 'اختر الدرس'),
                      items: lessons.map((l) => DropdownMenuItem(value: l.id, child: Text(l.title))).toList(),
                      onChanged: (v) => setState(() => _selectedLessonId = v),
                    ),
                  ],
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => _startQuiz(provider),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('بدء الاختبار بالمؤقت'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Text('سجل الاختبارات السابقة', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          if (provider.quizAttempts.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text('لم تجتز أي اختبار بعد. ابدأ أول اختبار الآن!'),
              ),
            )
          else
            ...provider.quizAttempts.map((a) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: cs.primaryContainer,
                      child: Text(a.scoreOutOf20.toStringAsFixed(0),
                          style: TextStyle(fontWeight: FontWeight.bold, color: cs.primary)),
                    ),
                    title: Text(a.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${a.correctCount}/${a.totalQuestions} صحيحة • ${a.createdAt}'),
                    trailing: Text('${a.scoreOutOf20.toStringAsFixed(1)}/20',
                        style: TextStyle(fontWeight: FontWeight.bold, color: cs.primary)),
                  ),
                )),
        ],
      ),
    );
  }
}
