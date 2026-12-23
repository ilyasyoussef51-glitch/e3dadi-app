import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_provider.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('الإشعارات والتنبيهات')),
      body: provider.notifications.isEmpty
          ? const Center(child: Text('لا توجد إشعارات حالياً.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: provider.notifications.length,
              itemBuilder: (context, index) {
                final n = provider.notifications[index];
                IconData icon = Icons.notifications_rounded;
                if (n.type == 'exam') icon = Icons.assignment_rounded;
                if (n.type == 'lesson') icon = Icons.menu_book_rounded;
                if (n.type == 'correction') icon = Icons.check_circle_rounded;

                return Card(
                  color: n.isRead ? null : cs.primaryContainer.withValues(alpha: 0.28),
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: cs.primary.withValues(alpha: 0.14),
                      child: Icon(icon, color: cs.primary),
                    ),
                    title: Text(n.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(n.body),
                        const SizedBox(height: 4),
                        Text(n.createdAt, style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
                      ],
                    ),
                    onTap: () => provider.markNotificationRead(n),
                  ),
                );
              },
            ),
    );
  }
}
