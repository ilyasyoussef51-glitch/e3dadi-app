import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_provider.dart';
import '../lessons/lesson_detail_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _editProfileDialog(BuildContext context, AppProvider provider) {
    final nameCtrl = TextEditingController(text: provider.studentName);
    final urlCtrl = TextEditingController(text: provider.serverUrl);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('تعديل الملف الشخصي والإعدادات'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'اسم التلميذ'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: urlCtrl,
              decoration: const InputDecoration(labelText: 'رابط خادم لوحة الإدارة (API)'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')),
          FilledButton(
            onPressed: () {
              provider.updateStudentProfile(name: nameCtrl.text, newServerUrl: urlCtrl.text);
              Navigator.pop(context);
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final cs = Theme.of(context).colorScheme;
    final currentLevel = provider.levelById(provider.selectedLevelId);
    final downloadedLessons = provider.allLessons.where((l) => l.isDownloaded).toList();
    final favoriteLessons = provider.allLessons.where((l) => l.isFavorite).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('الملف الشخصي للتلميذ'),
        actions: [
          IconButton(
            tooltip: 'تعديل',
            icon: const Icon(Icons.edit_rounded),
            onPressed: () => _editProfileDialog(context, provider),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Student Header Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: cs.primary,
                    child: const Icon(Icons.person_rounded, color: Colors.white, size: 32),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(provider.studentName,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(currentLevel?.nameAr ?? '', style: TextStyle(color: cs.primary)),
                        if (provider.isPremium)
                          const Text('عضوية إعدادي بريميوم ⭐',
                              style: TextStyle(fontSize: 12, color: Colors.amber, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Stats Grid
          Row(
            children: [
              _StatBox(
                label: 'الدروس المكتملة',
                value: '${provider.completedLessonsCount}',
                icon: Icons.check_circle_rounded,
                color: Colors.green,
              ),
              const SizedBox(width: 10),
              _StatBox(
                label: 'التمارين المنجزة',
                value: '${provider.exercisesSolvedCount}',
                icon: Icons.fitness_center_rounded,
                color: cs.primary,
              ),
              const SizedBox(width: 10),
              _StatBox(
                label: 'معدل التقدم',
                value: '${(provider.overallProgressRate * 100).round()}%',
                icon: Icons.trending_up_rounded,
                color: cs.secondary,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Controls: Dark mode, Offline mode, Sync, Premium
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(Icons.dark_mode_rounded),
                  title: const Text('الوضع الليلي'),
                  value: provider.isDarkMode,
                  onChanged: (_) => provider.toggleDarkMode(),
                ),
                SwitchListTile(
                  secondary: const Icon(Icons.offline_bolt_rounded),
                  title: const Text('وضع العمل دون إنترنت'),
                  subtitle: const Text('تصفح الدروس المحفوظة وملفات PDF محلياً'),
                  value: provider.isOfflineOnly,
                  onChanged: provider.toggleOfflineOnly,
                ),
                SwitchListTile(
                  secondary: const Icon(Icons.workspace_premium_rounded, color: Colors.amber),
                  title: const Text('اشتراك إعدادي بريميوم (اختياري)'),
                  subtitle: const Text('إزالة الإعلانات مع بقاء جميع الدروس الأساسية مجانية'),
                  value: provider.isPremium,
                  onChanged: provider.setPremium,
                ),
                ListTile(
                  leading: const Icon(Icons.sync_rounded),
                  title: const Text('مزامنة المحتوى مع لوحة الإدارة'),
                  subtitle: Text(provider.serverUrl),
                  onTap: () async {
                    final res = await provider.syncNow();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res.message)));
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Offline Downloaded Lessons
          Text('الدروس المحفوظة دون إنترنت (${downloadedLessons.length})',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 8),
          ...downloadedLessons.map((l) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: Icon(Icons.offline_pin_rounded, color: cs.primary),
                  title: Text(l.title),
                  subtitle: Text(l.unitTitle),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => LessonDetailScreen(lesson: l)),
                  ),
                ),
              )),

          if (favoriteLessons.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text('الدروس المفضلة (${favoriteLessons.length})',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 8),
            ...favoriteLessons.map((l) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.bookmark_rounded, color: Colors.amber),
                    title: Text(l.title),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => LessonDetailScreen(lesson: l)),
                    ),
                  ),
                )),
          ],

          const SizedBox(height: 14),
          const Text('سجل النشاط الأخير', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 8),
          if (provider.activityLogs.isEmpty)
            const Card(child: Padding(padding: EdgeInsets.all(16), child: Text('لا يوجد نشاط مسجل بعد.')))
          else
            ...provider.activityLogs.take(10).map((log) => ListTile(
                  dense: true,
                  leading: const Icon(Icons.history_rounded, size: 18),
                  title: Text('${log.action}: ${log.targetTitle}'),
                  subtitle: Text(log.timestamp),
                )),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatBox({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          child: Column(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 6),
              Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              Text(label, style: const TextStyle(fontSize: 11), textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
