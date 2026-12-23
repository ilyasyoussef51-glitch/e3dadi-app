import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/models.dart';
import '../../core/providers/app_provider.dart';

class ExerciseSessionScreen extends StatefulWidget {
  final String title;
  final List<Exercise> exercises;

  const ExerciseSessionScreen({
    super.key,
    required this.title,
    required this.exercises,
  });

  @override
  State<ExerciseSessionScreen> createState() => _ExerciseSessionScreenState();
}

class _ExerciseSessionScreenState extends State<ExerciseSessionScreen> {
  int _index = 0;
  String? _selectedAnswer;
  bool _submitted = false;
  int _earnedPoints = 0;
  int _totalPoints = 0;
  int _correctCount = 0;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _totalPoints = widget.exercises.fold(0, (sum, e) => sum + e.points);
  }

  void _checkAnswer() {
    if (_selectedAnswer == null) return;
    final ex = widget.exercises[_index];
    final isCorrect = _selectedAnswer == ex.correctAnswer;
    setState(() {
      _submitted = true;
      if (isCorrect) {
        _earnedPoints += ex.points;
        _correctCount++;
      }
    });
  }

  void _next() {
    if (_index + 1 < widget.exercises.length) {
      setState(() {
        _index++;
        _selectedAnswer = null;
        _submitted = false;
      });
    } else {
      context.read<AppProvider>().recordExerciseSolved(widget.exercises.length);
      setState(() => _finished = true);
    }
  }

  void _retry() {
    setState(() {
      _index = 0;
      _selectedAnswer = null;
      _submitted = false;
      _earnedPoints = 0;
      _correctCount = 0;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    if (_finished) {
      final ratio = _totalPoints > 0 ? _earnedPoints / _totalPoints : 0.0;
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      ratio >= 0.5 ? Icons.emoji_events_rounded : Icons.refresh_rounded,
                      size: 64,
                      color: ratio >= 0.5 ? Colors.amber : cs.primary,
                    ),
                    const SizedBox(height: 14),
                    const Text('أحسنت! انتهت سلسلة التمارين',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Text('الإجابات الصحيحة: $_correctCount من ${widget.exercises.length}'),
                    Text('مجموع النقاط: $_earnedPoints / $_totalPoints',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: cs.primary)),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          onPressed: _retry,
                          icon: const Icon(Icons.replay_rounded),
                          label: const Text('إعادة المحاولة'),
                        ),
                        const SizedBox(width: 12),
                        FilledButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('إنهاء'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final ex = widget.exercises[_index];
    final isCorrect = _selectedAnswer == ex.correctAnswer;

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.title} (${_index + 1}/${widget.exercises.length})'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LinearProgressIndicator(
            value: (_index + 1) / widget.exercises.length,
            borderRadius: BorderRadius.circular(8),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Chip(label: Text(ex.type.labelAr)),
              const SizedBox(width: 8),
              Chip(label: Text(ex.difficultyAr)),
              const Spacer(),
              Text('$_earnedPoints نقطة', style: TextStyle(fontWeight: FontWeight.bold, color: cs.primary)),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Text(
                ex.question,
                style: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.bold, height: 1.6),
              ),
            ),
          ),
          const SizedBox(height: 14),
          ...ex.options.map((opt) {
            Color? tileColor;
            if (_submitted) {
              if (opt == ex.correctAnswer) {
                tileColor = Colors.green.withValues(alpha: 0.18);
              } else if (opt == _selectedAnswer && !isCorrect) {
                tileColor = Colors.red.withValues(alpha: 0.18);
              }
            } else if (opt == _selectedAnswer) {
              tileColor = cs.primaryContainer.withValues(alpha: 0.5);
            }

            return Card(
              color: tileColor,
              margin: const EdgeInsets.only(bottom: 10),
              child: RadioListTile<String>(
                value: opt,
                groupValue: _selectedAnswer,
                title: Text(opt, style: const TextStyle(fontWeight: FontWeight.w600)),
                onChanged: _submitted ? null : (val) => setState(() => _selectedAnswer = val),
              ),
            );
          }),
          if (_submitted) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: (isCorrect ? Colors.green : Colors.orange).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: isCorrect ? Colors.green : Colors.orange),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isCorrect ? '✅ إجابة صحيحة! (+${ex.points} نقط)' : '❌ إجابة غير صحيحة — الصحيح هو: ${ex.correctAnswer}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text('التفسير: ${ex.explanation}', style: const TextStyle(height: 1.5)),
                ],
              ),
            ),
          ],
          const SizedBox(height: 18),
          if (!_submitted)
            FilledButton(
              onPressed: _selectedAnswer == null ? null : _checkAnswer,
              child: const Text('تحقق من الإجابة'),
            )
          else
            FilledButton.icon(
              onPressed: _next,
              icon: const Icon(Icons.arrow_forward_rounded),
              label: Text(_index + 1 < widget.exercises.length ? 'التمرين التالي' : 'عرض النتيجة النهائية'),
            ),
        ],
      ),
    );
  }
}
