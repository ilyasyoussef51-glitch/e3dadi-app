import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/models.dart';
import '../../core/providers/app_provider.dart';
import '../exercises/exercise_session_screen.dart';
import '../lessons/lesson_detail_screen.dart';

class SubjectLessonsScreen extends StatelessWidget {
  final Subject subject;
  const SubjectLessonsScreen({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final cs = Theme.of(context).colorScheme;
    final lessons = provider.allLessons
        .where((l) => l.subjectId == subject.id)
        .toList();
    final term1 = lessons.where((l) => l.term == 1).toList();
    final term2 = lessons.where((l) => l.term == 2).toList();
    final subjExercises = provider.allExercises
        .where((e) => e.subjectId == subject.id)
        .toList();
    final isFavSubj = provider.favoriteSubjectIds.contains(subject.id);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(subject.nameAr),
          actions: [
            IconButton(
              tooltip: 'إضافة للمواد المفضلة',
              icon: Icon(isFavSubj ? Icons.star_rounded : Icons.star_outline_rounded,
                  color: isFavSubj ? Colors.amber : null),
              onPressed: () => provider.toggleFavoriteSubject(subject.id),
            ),
            if (subjExercises.isNotEmpty)
              TextButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ExerciseSessionScreen(
                      title: 'تمارين ${subject.nameAr}',
                      exercises: subjExercises,
                    ),
                  ),
                ),
                icon: const Icon(Icons.quiz_rounded, size: 18),
                label: const Text('تمارين'),
              ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'الدورة الأولى'),
              Tab(text: 'الدورة الثانية'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _LessonsList(lessons: term1, cs: cs),
            _LessonsList(lessons: term2, cs: cs),
          ],
        ),
      ),
    );
  }
}

class _LessonsList extends StatelessWidget {
  final List<Lesson> lessons;
  final ColorScheme cs;
  const _LessonsList({required this.lessons, required this.cs});

  @override
  Widget build(BuildContext context) {
    if (lessons.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.hourglass_empty_rounded, size: 48, color: cs.primary),
              const SizedBox(height: 12),
              const Text(
                'دروس هذه الدورة قيد الإضافة وفق المقرر المغربي الرسمي.',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: lessons.length,
      itemBuilder: (context, index) {
        final lesson = lessons[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: CircleAvatar(
              backgroundColor: lesson.isCompleted
                  ? Colors.green.withValues(alpha: 0.16)
                  : cs.primaryContainer,
              child: Icon(
                lesson.isComingSoon
                    ? Icons.schedule_rounded
                    : (lesson.isCompleted ? Icons.check_rounded : Icons.article_rounded),
                color: lesson.isCompleted ? Colors.green : cs.primary,
              ),
            ),
            title: Text(lesson.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(lesson.unitTitle, style: TextStyle(fontSize: 12, color: cs.primary)),
                const SizedBox(height: 2),
                Text(
                  lesson.isComingSoon ? 'قيد الإضافة' : lesson.summary,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (lesson.isFavorite)
                  const Icon(Icons.bookmark_rounded, color: Colors.amber, size: 18),
                if (lesson.isDownloaded)
                  Icon(Icons.offline_pin_rounded, color: cs.primary, size: 18),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_forward_ios_rounded, size: 15),
              ],
            ),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => LessonDetailScreen(lesson: lesson)),
            ),
          ),
        );
      },
    );
  }
}
