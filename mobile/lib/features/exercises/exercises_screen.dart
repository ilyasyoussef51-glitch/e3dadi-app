import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/models.dart';
import '../../core/providers/app_provider.dart';
import 'exercise_session_screen.dart';

class ExercisesScreen extends StatefulWidget {
  const ExercisesScreen({super.key});

  @override
  State<ExercisesScreen> createState() => _ExercisesScreenState();
}

class _ExercisesScreenState extends State<ExercisesScreen> {
  String? _selectedSubjectId;
  ExerciseType? _selectedType;
  String? _selectedDifficulty;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final cs = Theme.of(context).colorScheme;
    final subjects = provider.currentLevelSubjects;
    final filtered = provider.currentLevelExercises.where((e) {
      if (_selectedSubjectId != null && e.subjectId != _selectedSubjectId) return false;
      if (_selectedType != null && e.type != _selectedType) return false;
      if (_selectedDifficulty != null && e.difficulty != _selectedDifficulty) return false;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('بنك التمارين التفاعلي')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Subject filter
          DropdownButtonFormField<String?>(
            value: _selectedSubjectId,
            decoration: const InputDecoration(labelText: 'تصفية حسب المادة'),
            items: [
              const DropdownMenuItem(value: null, child: Text('جميع المواد')),
              ...subjects.map((s) => DropdownMenuItem(value: s.id, child: Text(s.nameAr))),
            ],
            onChanged: (v) => setState(() => _selectedSubjectId = v),
          ),
          const SizedBox(height: 12),
          // Type filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                FilterChip(
                  label: const Text('الكل'),
                  selected: _selectedType == null,
                  onSelected: (_) => setState(() => _selectedType = null),
                ),
                const SizedBox(width: 6),
                ...ExerciseType.values.map((t) => Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: FilterChip(
                        label: Text(t.labelAr),
                        selected: _selectedType == t,
                        onSelected: (_) => setState(() => _selectedType = _selectedType == t ? null : t),
                      ),
                    )),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Difficulty filter
          Row(
            children: [
              const Text('المستوى: ', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
              ...[('easy', 'سهل'), ('medium', 'متوسط'), ('hard', 'متقدم')].map((item) {
                final selected = _selectedDifficulty == item.$1;
                return Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: ChoiceChip(
                    label: Text(item.$2),
                    selected: selected,
                    onSelected: (_) => setState(
                      () => _selectedDifficulty = selected ? null : item.$1,
                    ),
                  ),
                );
              }),
            ],
          ),
          const SizedBox(height: 16),
          if (filtered.isNotEmpty)
            FilledButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExerciseSessionScreen(
                    title: 'سلسلة تمارين (${filtered.length})',
                    exercises: filtered,
                  ),
                ),
              ),
              icon: const Icon(Icons.play_circle_filled_rounded),
              label: Text('ابدأ حل جميع التمارين المطابقة (${filtered.length})'),
            ),
          const SizedBox(height: 14),
          if (filtered.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.search_off_rounded, size: 42, color: cs.primary),
                    const SizedBox(height: 8),
                    const Text('لا توجد تمارين مطابقة لهذه التصفية حالياً.'),
                  ],
                ),
              ),
            )
          else
            ...filtered.map((ex) {
              final subj = provider.subjectById(ex.subjectId);
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: cs.primaryContainer,
                    child: Text('${ex.points}ن', style: TextStyle(color: cs.primary, fontWeight: FontWeight.bold)),
                  ),
                  title: Text(ex.question, maxLines: 2, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                  subtitle: Text('${subj?.nameAr ?? ""} • ${ex.type.labelAr} • ${ex.difficultyAr}'),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 15),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ExerciseSessionScreen(title: subj?.nameAr ?? 'تمرين', exercises: [ex]),
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
