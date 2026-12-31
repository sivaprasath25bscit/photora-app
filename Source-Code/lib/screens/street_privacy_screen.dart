import 'package:material_ui/material_ui.dart';

import '../data/photora_data.dart';
import '../models/guide_item.dart';
import '../theme/app_theme.dart';
import '../widgets/disclaimer_banner.dart';
import '../widgets/guide_card.dart';
import '../widgets/guide_detail_sheet.dart';

class StreetPrivacyScreen extends StatelessWidget {
  const StreetPrivacyScreen({
    super.key,
    required this.activeMode,
    required this.onModeChanged,
    required this.bookmarks,
    required this.onToggleBookmark,
  });

  final GuideSection activeMode;
  final ValueChanged<GuideSection> onModeChanged;
  final Set<String> bookmarks;
  final ValueChanged<String> onToggleBookmark;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isPrivacy = activeMode == GuideSection.privacy;
    final items = isPrivacy ? PhotoraData.privacy : PhotoraData.street;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Text(
            isPrivacy ? 'Privacy in Public' : 'Street Rules',
            style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            isPrivacy
                ? 'Expectation of privacy zones, BNS, IT Act & consent.'
                : 'Candid ethics, dignity & calm confrontation tips.',
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          SegmentedButton<GuideSection>(
            segments: const [
              ButtonSegment(
                value: GuideSection.privacy,
                icon: Icon(Icons.privacy_tip_outlined),
                label: Text('Privacy'),
              ),
              ButtonSegment(
                value: GuideSection.street,
                icon: Icon(Icons.directions_walk_outlined),
                label: Text('Street'),
              ),
            ],
            selected: {isPrivacy ? GuideSection.privacy : GuideSection.street},
            onSelectionChanged: (selection) => onModeChanged(selection.first),
          ),
          const SizedBox(height: 16),
          if (isPrivacy) const _ZoneComparisonCard() else const _StreetGoldenTipCard(),
          const SizedBox(height: 16),
          for (final item in items) ...[
            GuideCard(
              item: item,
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

class _ZoneComparisonCard extends StatelessWidget {
  const _ZoneComparisonCard();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Expectation of Privacy — At a Glance',
              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            const _ZoneRow(
              color: AppTheme.statusAllowed,
              icon: Icons.park_outlined,
              label: 'Lower expectation (Open)',
              detail: 'Streets, parks, markets, beaches — incidental shots generally fine.',
            ),
            const SizedBox(height: 10),
            const _ZoneRow(
              color: AppTheme.statusRestricted,
              icon: Icons.do_not_disturb_alt_outlined,
              label: 'High expectation (Private)',
              detail: 'Restrooms, clinics, changing rooms, nursing spaces — strictly illegal.',
            ),
          ],
        ),
      ),
    );
  }
}

class _ZoneRow extends StatelessWidget {
  const _ZoneRow({
    required this.color,
    required this.icon,
    required this.label,
    required this.detail,
  });

  final Color color;
  final IconData icon;
  final String label;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: color),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textTheme.labelLarge?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                detail,
                style: textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StreetGoldenTipCard extends StatelessWidget {
  const _StreetGoldenTipCard();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.secondaryContainer.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.secondary.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lightbulb_outline, color: colors.secondary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Golden Rule of Street Craft',
                  style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  'Be visible, stay polite, and lower your camera immediately if someone signals no. Respect always makes better photography.',
                  style: textTheme.bodySmall?.copyWith(height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
