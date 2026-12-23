import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_provider.dart';
import '../../core/services/monetization_service.dart';
import '../../core/widgets/subject_icon.dart';
import '../ai_tutor/ai_tutor_screen.dart';
import '../exams/exam_detail_screen.dart';
import '../exercises/exercise_session_screen.dart';
import '../lessons/lesson_detail_screen.dart';
import '../levels/subject_lessons_screen.dart';
import '../notifications/notifications_screen.dart';
import '../quiz/quiz_system_screen.dart';
import '../search/search_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final cs = Theme.of(context).colorScheme;
    final currentLevel = provider.levelById(provider.selectedLevelId);
    final subjects = provider.currentLevelSubjects;
    final latestLessons = provider.currentLevelLessons.take(5).toList();
    final popularExams = [...provider.currentLevelExams]
      ..sort((a, b) => b.viewsCount.compareTo(a.viewsCount));
    final suggestedExercises = provider.currentLevelExercises.take(4).toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: cs.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.school_rounded, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('إعدادي | E3DADI', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                Text('التعليم الثانوي الإعدادي', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'الوضع الليلي/النهاري',
            icon: Icon(provider.isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
            onPressed: provider.toggleDarkMode,
          ),
          Stack(
            children: [
              IconButton(
                tooltip: 'الإشعارات',
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                ),
              ),
              if (provider.unreadNotificationsCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(color: cs.error, shape: BoxShape.circle),
                    child: Text(
                      '${provider.unreadNotificationsCount}',
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: provider.syncNow,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            // Welcome & Progress Card
            Container(
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [cs.primary, cs.primary.withValues(alpha: 0.78)],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'مرحباً، ${provider.studentName} 👋',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (provider.isOfflineOnly)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.offline_bolt, color: Colors.white, size: 14),
                              SizedBox(width: 4),
                              Text('دون إنترنت', style: TextStyle(color: Colors.white, fontSize: 11)),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    currentLevel?.descriptionAr ?? '',
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 12.5),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('تقدمك الدراسي', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                      Text(
                        '${(provider.overallProgressRate * 100).round()}%',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: provider.overallProgressRate,
                      minHeight: 8,
                      backgroundColor: Colors.white.withValues(alpha: 0.25),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.amberAccent),
                    ),
                  ),
                ],
              ),
            ),

            // Global Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SearchScreen()),
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardTheme.color,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: cs.outlineVariant),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search_rounded, color: cs.primary),
                      const SizedBox(width: 10),
                      Text(
                        'ابحث عن درس، مادة، تمرين، امتحان أو تصحيح...',
                        style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13.5),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Level Selector
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Row(
                children: provider.levels.map((lvl) {
                  final selected = lvl.id == provider.selectedLevelId;
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: ChoiceChip(
                        label: Center(
                          child: Text(
                            lvl.shortName,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: selected ? Colors.white : cs.onSurface,
                            ),
                          ),
                        ),
                        selected: selected,
                        selectedColor: cs.primary,
                        showCheckmark: false,
                        onSelected: (_) => provider.setSelectedLevel(lvl.id),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            // Quick Action Cards (Smart Tutor + Timed Quiz)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    child: _QuickActionCard(
                      icon: Icons.psychology_rounded,
                      title: 'الأستاذ الذكي',
                      subtitle: 'شرح وحل خطوة بخطوة',
                      color: const Color(0xFF6A1B9A),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AiTutorScreen()),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _QuickActionCard(
                      icon: Icons.timer_rounded,
                      title: 'نظام الاختبارات',
                      subtitle: 'اختبارات بمؤقت من 20',
                      color: const Color(0xFFD84315),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const QuizSystemScreen()),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Subjects Grid
            _SectionHeader(title: 'المواد الدراسية (${currentLevel?.nameAr ?? ""})'),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2.25,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: subjects.length,
              itemBuilder: (context, index) {
                final subj = subjects[index];
                final subjColor = Color(subj.colorHex);
                return InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SubjectLessonsScreen(subject: subj)),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardTheme.color,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: subjColor.withValues(alpha: 0.25)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: subjColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(getSubjectIcon(subj.iconName), color: subjColor, size: 22),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            subj.nameAr,
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            AdBannerSlot(
              isPremium: provider.isPremium,
              onUpgradeTap: () => provider.setPremium(true),
            ),

            // Latest Added Lessons
            _SectionHeader(title: 'آخر الدروس المضافة'),
            SizedBox(
              height: 152,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: latestLessons.length,
                itemBuilder: (context, index) {
                  final lesson = latestLessons[index];
                  final subj = provider.subjectById(lesson.subjectId);
                  return Container(
                    width: 240,
                    margin: const EdgeInsets.only(left: 12),
                    child: Card(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => LessonDetailScreen(lesson: lesson)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Chip(
                                    label: Text(subj?.nameAr ?? '', style: const TextStyle(fontSize: 10.5)),
                                    visualDensity: VisualDensity.compact,
                                    padding: EdgeInsets.zero,
                                  ),
                                  const Spacer(),
                                  if (lesson.isDownloaded)
                                    Icon(Icons.offline_pin_rounded, size: 18, color: cs.primary),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                lesson.title,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const Spacer(),
                              Text(
                                lesson.unitTitle,
                                style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Most Viewed Exams
            _SectionHeader(title: 'الامتحانات الأكثر مشاهدة'),
            ...popularExams.take(3).map((exam) {
              final subj = provider.subjectById(exam.subjectId);
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: cs.primaryContainer,
                      child: Icon(Icons.assignment_rounded, color: cs.primary),
                    ),
                    title: Text(exam.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                    subtitle: Text('${subj?.nameAr ?? ""} • ${exam.viewsCount} مشاهدة • ${exam.durationMinutes} د'),
                    trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: exam)),
                    ),
                  ),
                ),
              );
            }),

            // Suggested Exercises
            if (suggestedExercises.isNotEmpty) ...[
              _SectionHeader(title: 'تمارين مقترحة لك'),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: cs.secondaryContainer,
                      child: Icon(Icons.fitness_center_rounded, color: cs.secondary),
                    ),
                    title: const Text('سلسلة تمارين تفاعلية سريعة', style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${suggestedExercises.length} تمارين متنوعة مع التصحيح الفوري والشرح'),
                    trailing: FilledButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ExerciseSessionScreen(
                            title: 'تمارين مقترحة',
                            exercises: suggestedExercises,
                          ),
                        ),
                      ),
                      child: const Text('ابدأ'),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withValues(alpha: 0.28)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 13.5)),
                  Text(subtitle, style: const TextStyle(fontSize: 10.5), maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
