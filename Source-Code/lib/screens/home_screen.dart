import 'package:material_ui/material_ui.dart';

import '../data/photora_data.dart';
import '../models/guide_item.dart';
import '../theme/app_theme.dart';
import '../widgets/disclaimer_banner.dart';
import '../widgets/guide_card.dart';
import '../widgets/guide_detail_sheet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.bookmarks,
    required this.checkedCount,
    required this.themeMode,
    required this.onCycleTheme,
    required this.onNavigateToTab,
    required this.onOpenStreetMode,
    required this.onToggleBookmark,
  });

  final Set<String> bookmarks;
  final int checkedCount;
  final ThemeMode themeMode;
  final VoidCallback onCycleTheme;
  final ValueChanged<int> onNavigateToTab;
  final ValueChanged<GuideSection> onOpenStreetMode;
  final ValueChanged<String> onToggleBookmark;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final highlights = PhotoraData.featuredHighlights();

    final themeIcon = switch (themeMode) {
      ThemeMode.light => Icons.light_mode_outlined,
      ThemeMode.dark => Icons.dark_mode_outlined,
      ThemeMode.system => Icons.brightness_auto_outlined,
    };

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [colors.primary, colors.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.camera_outlined, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Photora',
                      style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    Text(
                      'India Photography Law & Ethics Guide',
                      style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              IconButton.filledTonal(
                tooltip: 'Theme: ${themeMode.name}',
                onPressed: onCycleTheme,
                icon: Icon(themeIcon),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colors.primary, const Color(0xFF1E1B4B)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'OFFLINE-FIRST POCKET GUIDE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Know the rules.\nProtect your rights.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Understand Indian photography rules, legal rights, public privacy, and street ethics — ready even without internet.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppTheme.accent,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () => onNavigateToTab(1),
                      icon: const Icon(Icons.explore_outlined),
                      label: const Text('Explore Rules'),
                    ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: BorderSide(color: Colors.white.withValues(alpha: 0.5)),
                      ),
                      onPressed: () => onNavigateToTab(4),
                      icon: const Icon(Icons.checklist_outlined),
                      label: Text('Checklist ($checkedCount/${PhotoraData.checklist.length})'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Explore Topics',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.28,
            children: [
              _TopicTile(
                icon: Icons.gavel_outlined,
                color: colors.primary,
                title: 'India Rules',
                count: '${PhotoraData.rules.length} guides',
                onTap: () => onNavigateToTab(1),
              ),
              _TopicTile(
                icon: Icons.verified_user_outlined,
                color: AppTheme.statusAllowed,
                title: 'Legal Rights',
                count: '${PhotoraData.rights.length} rights',
                onTap: () => onNavigateToTab(2),
              ),
              _TopicTile(
                icon: Icons.privacy_tip_outlined,
                color: AppTheme.statusRestricted,
                title: 'Public Privacy',
                count: '${PhotoraData.privacy.length} rules',
                onTap: () => onOpenStreetMode(GuideSection.privacy),
              ),
              _TopicTile(
                icon: Icons.directions_walk_outlined,
                color: AppTheme.accent,
                title: 'Street Craft',
                count: '${PhotoraData.street.length} rules',
                onTap: () => onOpenStreetMode(GuideSection.street),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Quick Highlights',
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              Text(
                '${bookmarks.length} saved',
                style: textTheme.labelMedium?.copyWith(color: colors.primary, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (final item in highlights) ...[
            GuideCard(
              item: item,
              showSectionChip: true,
              isBookmarked: bookmarks.contains(item.id),
              onToggleBookmark: () => onToggleBookmark(item.id),
              onTap: () => showGuideDetailSheet(
                context,
                item: item,
                isBookmarked: bookmarks.contains(item.id),
                onToggleBookmark: () => onToggleBookmark(item.id),
              ),
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 4),
          const DisclaimerBanner(),
        ],
      ),
    );
  }
}

class _TopicTile extends StatelessWidget {
  const _TopicTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.count,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    count,
                    style: textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
