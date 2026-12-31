import 'package:material_ui/material_ui.dart';

import '../models/guide_item.dart';
import '../theme/app_theme.dart';
import 'disclaimer_banner.dart';
import 'status_badge.dart';

Future<void> showGuideDetailSheet(
  BuildContext context, {
  required GuideItem item,
  required bool isBookmarked,
  required VoidCallback onToggleBookmark,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) => _GuideDetailSheetBody(
      item: item,
      initialBookmarked: isBookmarked,
      onToggleBookmark: onToggleBookmark,
    ),
  );
}

class _GuideDetailSheetBody extends StatefulWidget {
  const _GuideDetailSheetBody({
    required this.item,
    required this.initialBookmarked,
    required this.onToggleBookmark,
  });

  final GuideItem item;
  final bool initialBookmarked;
  final VoidCallback onToggleBookmark;

  @override
  State<_GuideDetailSheetBody> createState() => _GuideDetailSheetBodyState();
}

class _GuideDetailSheetBodyState extends State<_GuideDetailSheetBody> {
  late bool _bookmarked;

  @override
  void initState() {
    super.initState();
    _bookmarked = widget.initialBookmarked;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final item = widget.item;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.72,
      minChildSize: 0.45,
      maxChildSize: 0.94,
      builder: (context, scrollController) => ListView(
        controller: scrollController,
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(item.icon, color: colors.onPrimaryContainer),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${item.section.label} · ${item.category}',
                      style: textTheme.labelMedium?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      item.title,
                      style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              StatusBadge(status: item.status),
              if (item.legalRef != null)
                Chip(
                  avatar: const Icon(Icons.menu_book_outlined, size: 16),
                  label: Text(item.legalRef!, style: textTheme.labelSmall),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            item.details,
            style: textTheme.bodyLarge?.copyWith(height: 1.55),
          ),
          if (item.dos.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(
              'Recommended (Do)',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppTheme.statusAllowed,
              ),
            ),
            const SizedBox(height: 8),
            for (final point in item.dos)
              _BulletRow(
                icon: Icons.check_circle,
                color: AppTheme.statusAllowed,
                text: point,
              ),
          ],
          if (item.donts.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              'Avoid (Don\'t)',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppTheme.statusRestricted,
              ),
            ),
            const SizedBox(height: 8),
            for (final point in item.donts)
              _BulletRow(
                icon: Icons.cancel,
                color: AppTheme.statusRestricted,
                text: point,
              ),
          ],
          const SizedBox(height: 22),
          FilledButton.icon(
            onPressed: () {
              widget.onToggleBookmark();
              setState(() => _bookmarked = !_bookmarked);
            },
            icon: Icon(_bookmarked ? Icons.bookmark : Icons.bookmark_border),
            label: Text(_bookmarked ? 'Saved in Bookmarks' : 'Save to Bookmarks'),
          ),
          const SizedBox(height: 16),
          const DisclaimerBanner(),
        ],
      ),
    );
  }
}

class _BulletRow extends StatelessWidget {
  const _BulletRow({
    required this.icon,
    required this.color,
    required this.text,
  });

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}
