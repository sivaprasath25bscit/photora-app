import 'package:material_ui/material_ui.dart';

import '../data/photora_data.dart';
import '../widgets/disclaimer_banner.dart';
import '../widgets/guide_card.dart';
import '../widgets/guide_detail_sheet.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({
    super.key,
    required this.bookmarks,
    required this.checkedItems,
    required this.onToggleBookmark,
    required this.onToggleChecklist,
    required this.onResetChecklist,
  });

  final Set<String> bookmarks;
  final Set<String> checkedItems;
  final ValueChanged<String> onToggleBookmark;
  final ValueChanged<String> onToggleChecklist;
  final VoidCallback onResetChecklist;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final savedItems = PhotoraData.allItems
        .where((item) => bookmarks.contains(item.id))
        .toList();
    final checklist = PhotoraData.checklist;
    final progress = checklist.isEmpty ? 0.0 : checkedItems.length / checklist.length;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Text(
            'Saved & Checklist',
            style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Your offline bookmarks and pre-shoot readiness tracker.',
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Pre-Shoot Checklist',
                          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                        ),
                      ),
                      if (checkedItems.isNotEmpty)
                        TextButton(
                          onPressed: onResetChecklist,
                          child: const Text('Reset'),
                        ),
                    ],
                  ),
                  Text(
                    '${checkedItems.length} of ${checklist.length} completed',
                    style: textTheme.labelMedium?.copyWith(color: colors.primary, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(value: progress, minHeight: 8),
                  ),
                  const SizedBox(height: 10),
                  for (final item in checklist)
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      value: checkedItems.contains(item.id),
                      onChanged: (_) => onToggleChecklist(item.id),
                      title: Text(
                        item.title,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          decoration: checkedItems.contains(item.id)
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      subtitle: Text(
                        '${item.category} · ${item.subtitle}',
                        style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Saved Bookmarks (${savedItems.length})',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          if (savedItems.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
                child: Column(
                  children: [
                    Icon(Icons.bookmark_border, size: 38, color: colors.onSurfaceVariant),
                    const SizedBox(height: 8),
                    Text(
                      'No bookmarks yet',
                      style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap the bookmark icon on any rule, right, or privacy guide to save it for quick offline access.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            )
          else
            for (final item in savedItems) ...[
              GuideCard(
                item: item,
                showSectionChip: true,
                isBookmarked: true,
                onToggleBookmark: () => onToggleBookmark(item.id),
                onTap: () => showGuideDetailSheet(
                  context,
                  item: item,
                  isBookmarked: true,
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
