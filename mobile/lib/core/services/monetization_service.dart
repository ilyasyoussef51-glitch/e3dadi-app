import 'package:flutter/material.dart';

class MonetizationService {
  static final MonetizationService instance = MonetizationService._();
  MonetizationService._();

  // AdMob Unit IDs (Test IDs ready for Google Play replacement)
  static const String androidBannerAdUnitId = 'ca-app-pub-3940256099942544/6300978111';
  static const String androidInterstitialAdUnitId = 'ca-app-pub-3940256099942544/1033173712';
}

/// Clean non-intrusive banner slot that hides automatically for Premium users,
/// while keeping all core educational content 100% free.
class AdBannerSlot extends StatelessWidget {
  final bool isPremium;
  final VoidCallback? onUpgradeTap;

  const AdBannerSlot({
    super.key,
    required this.isPremium,
    this.onUpgradeTap,
  });

  @override
  Widget build(BuildContext context) {
    if (isPremium) return const SizedBox.shrink();
    final cs = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(Icons.workspace_premium_rounded, color: cs.secondary, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'مساحة إعلانية (AdMob) — اشترك في إعدادي بريميوم لإزالة الإعلانات',
              style: Theme.of(context).textTheme.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (onUpgradeTap != null)
            TextButton(
              onPressed: onUpgradeTap,
              child: const Text('ترقية'),
            ),
        ],
      ),
    );
  }
}
